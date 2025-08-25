# Terraform configuration for AWS and Helm providers
# This file configures the required providers and their versions

terraform {
  # Minimum Terraform version required for this configuration
  required_version = ">= 1.12.0"

  # Required providers and their versions
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"  # Use AWS provider version 5.x
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.16" # Use Helm provider version 2.16.x
    }
  }

  # Backend configuration for storing Terraform state
  # Currently using local backend - consider using remote backend for team collaboration
  backend "local" {
    path = "./terraform.tfstate"
  }

}

# AWS provider configuration
provider "aws" {
  region = "us-east-1"  # AWS region for all resources

  # Default tags applied to all AWS resources created by this configuration
  default_tags {
    tags = {
      Environment = "Dev"                    # Environment identifier
      Project     = "devops-mr-cd"          # Project name
      Owner       = "Owner"                 # Resource owner
      Email       = var.owner_email         # Owner email (from variables)
      Source      = "/devops-mr-cd/infra"   # Source code location
    }
  }
}

# Helm provider configuration for deploying to Kubernetes
provider "helm" {
  kubernetes {
    # EKS cluster endpoint for Helm operations
    host                   = module.eks.cluster_endpoint
    # Cluster CA certificate for secure communication
    cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)
    # AWS CLI exec configuration for authentication
    exec {
      api_version = "client.authentication.k8s.io/v1beta1"
      args        = ["eks", "get-token", "--cluster-name", module.eks.cluster_name]
      command     = "aws"
    }
  }
}