#!/bin/bash
set -e

# ------------------------------
# Update system
# ------------------------------
sudo apt update -y
sudo apt upgrade -y

# ------------------------------
# Install Java (required for Jenkins)
# ------------------------------
sudo apt install -y fontconfig openjdk-17-jre curl gnupg

# ------------------------------
# Add Jenkins repository and key (stable)
# ------------------------------
sudo mkdir -p /usr/share/keyrings
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | sudo tee \
  /usr/share/keyrings/jenkins-keyring.asc > /dev/null

echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" | \
  sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

# ------------------------------
# Install Jenkins
# ------------------------------
sudo apt update -y
sudo apt install -y jenkins

# ------------------------------
# Enable and start Jenkins
# ------------------------------
sudo systemctl daemon-reload
sudo systemctl enable jenkins
sudo systemctl start jenkins

# ------------------------------
# Wait until Jenkins is running
# ------------------------------
while ! systemctl is-active --quiet jenkins; do
  echo "Waiting for Jenkins to start..."
  sleep 5
done

# ------------------------------
# Print initial admin password to logs
# ------------------------------
echo "Jenkins Initial Admin Password:" | tee -a /var/log/jenkins_setup.log
sudo cat /var/lib/jenkins/secrets/initialAdminPassword | tee -a /var/log/jenkins_setup.log


# ------------------------------
# Install Git
# ------------------------------
sudo apt-get install -y git

# ------------------------------
# Install Terraform
# ------------------------------
sudo apt-get install -y gnupg software-properties-common curl
curl -fsSL https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
sudo apt-add-repository "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main"
sudo apt-get update -y
sudo apt-get install -y terraform

# ------------------------------
# Install kubectl
# ------------------------------
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
chmod +x kubectl
sudo mv kubectl /usr/local/bin/

# ------------------------------
# Confirm installations
# ------------------------------
echo "Jenkins status: $(systemctl status jenkins | head -n 3)"
echo "Git version: $(git --version)"
echo "Terraform version: $(terraform version | head -n 1)"
echo "Kubectl version: $(kubectl version --client --short)"
