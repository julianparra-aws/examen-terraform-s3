terraform {
  required_version = ">= 1.5" ##Esta es la version de terraform a usar
  required_providers {
    aws = {
      source  = "hashicorp/aws" ##Este es el fabricante de terraform
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region 
}