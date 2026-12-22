terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket         = "dina-terraform-state-2026"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    use_lockfile   = true 
  }
}

# Configure AWS Provider
provider "aws" {
  region = "us-east-1"
}

# VPC Module
module "vpc" {
  source = "./modules/vpc"
  cluster_name         = var.cluster_name
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

# EKS Module
module "eks" {
  source = "./modules/eks"

  cluster_name    = var.cluster_name
   vpc_cidr       = var.vpc_cidr
  cluster_version = var.cluster_version
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnet_ids

  node_groups = var.node_groups
}

  subnet_ids      = module.vpc.private_subnet_ids
  node_groups     = var.node_groups
}

