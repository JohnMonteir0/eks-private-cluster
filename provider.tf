terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = ">= 5.95"
    }
  }
}

provider "aws" {
  region = "sa-east-1"
}

variable "cluster_name" {
  default = "eks-private"
}

variable "cluster_version" {
  default = "1.35"
}