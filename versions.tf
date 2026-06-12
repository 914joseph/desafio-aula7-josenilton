terraform {

  required_version = "~> 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }

    # Provider random: usado para gerar sufixos únicos no nome do bucket S3
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }

    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.4"
    }
  }
}

provider "aws" {

  region = "us-east-1"

  default_tags {
    tags = {
      Project     = "desafio-aula07"
      Environment = "dev"
      ManagedBy   = "terraform"
    }
  }
}