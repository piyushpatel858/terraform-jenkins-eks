terraform {
  backend "s3" {
    bucket         = "codepipeline-jenkins-terraform"
    key            = "eks/terraform.tfstate"
    region         = "us-east-2"
    dynamodb_table = "terraform-locks"
    encrypt        = true

  }
}
