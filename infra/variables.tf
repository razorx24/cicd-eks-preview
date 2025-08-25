# Terraform variables for the infrastructure configuration
# These variables define configurable parameters for the infrastructure

### VPC Configuration Variables

variable "vpc_name" {
  type        = string
  description = "The name of the VPC"
}

variable "vpc_cidr" {
  type        = string
  description = "The CIDR block for the VPC"
}

# variable "vpc_azs" {
#   type        = list(string)
#   description = "List of Availability zones to create VPC subnets"
# }

# variable "vpc_private_subnets" {
#   type        = list(string)
#   description = "List of private subnets to create in VPC"
# }

# variable "vpc_public_subnets" {
#   type        = list(string)
#   description = "List of public subnets to create in VPC"
# }

### ECR (Elastic Container Registry) Variables

variable "ecr_image_count" {
  type        = number
  description = "The maximum number of images that you want to retain in ECR"
}

variable "ecr_repository_name" {
  type        = string
  description = "The name of the ECR repository"
}

### EKS (Elastic Kubernetes Service) Variables

variable "eks_cluster_name" {
  type        = string
  description = "The name of the EKS cluster"
}

variable "eks_cluster_version" {
  type        = string
  description = "EKS Cluster version"
}

### GitHub Actions Variables

variable "github_repository" {
  type        = string
  description = "GitHub repository name in format 'owner/repository' for OIDC configuration"
  default     = "owner/repository"  # Default value, should be overridden in terraform.tfvars
}

### DNS and Domain Variables

variable "preview_domain" {
  type        = string
  description = "Domain name for preview environments (e.g., preview.local)"
  default     = "preview.local"  # Default value, should be overridden in terraform.tfvars
}

### General Configuration Variables

variable "owner_email" {
  type        = string
  description = "Email address of the resource owner for tagging purposes"
  default     = "owner@example.com"  # Default value, should be overridden in terraform.tfvars
}