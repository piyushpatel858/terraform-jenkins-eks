terraform {
  backend "s3" {
    bucket         = "codepipeline-jenkins-terraform"
    key            = "jenkins/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "terraform-locks"
  }
}
