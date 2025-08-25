# Terraform variable values for the infrastructure
# This file contains the actual values for the variables defined in variables.tf

# VPC Configuration
vpc_name = "cicd-eks-preview"
vpc_cidr = "10.0.0.0/16"
# vpc_azs             = ["us-east-1a", "us-east-1b"]
# vpc_private_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
# vpc_public_subnets  = ["10.0.101.0/24", "10.0.102.0/24"]

# ECR Configuration
ecr_repository_name = "flask-app"
ecr_image_count     = 5

# EKS Configuration
eks_cluster_name    = "cicd-eks-preview"
eks_cluster_version = "1.33"

# GitHub Actions Configuration
github_repository = "owner/repository"  # Replace with actual repository (e.g., "razorx24/cicd-eks-preview")

# DNS and Domain Configuration
preview_domain = "preview.local"  # Domain for preview environments

# General Configuration
owner_email = "owner@example.com"  # Replace with actual owner email