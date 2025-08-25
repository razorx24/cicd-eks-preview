# Route53 hosted zone configuration for preview environments
# This file sets up a private hosted zone for routing preview deployments

locals {
  zone_name = var.preview_domain  # Domain name for preview environments
}

# Reference to the default VPC for additional VPC association
data "aws_vpc" "default" {
  default = true
}

# Private hosted zone for EKS cluster
# This allows internal DNS resolution for preview environments
resource "aws_route53_zone" "private" {
  name    = local.zone_name
  comment = "Private hosted zone for EKS preview environments"

  # Associate with the EKS VPC
  vpc {
    vpc_id = module.vpc.vpc_id
  }
  # Also associate with default VPC for broader access
  vpc {
    vpc_id = data.aws_vpc.default.id
  }

  force_destroy = true  # Allow destruction even if records exist
}

### Subdomain-based routing configuration
# This creates a wildcard record for all subdomains under the preview domain
# Each preview deployment gets its own subdomain (e.g., preview-dev-abc123.preview.local)
resource "aws_route53_record" "preview" {
  name    = "*.${local.zone_name}"  # Wildcard for all subdomains
  type    = "A"
  zone_id = aws_route53_zone.private.zone_id
  alias {
    evaluate_target_health = false
    # ALB endpoint for ingress controller
    name                   = ${elb_url}
    zone_id                = ${elb_zone_id}  # ALB hosted zone ID
  }
}

### Path-based routing (commented out)
# Alternative approach using path-based routing instead of subdomain routing
# Uncomment and modify the ALB endpoint below if using path-based routing

# resource "aws_route53_record" "preview" {
#   name    = local.zone_name
#   type    = "A"
#   zone_id = aws_route53_zone.private.zone_id
#   alias {
#     evaluate_target_health = false
#     name                   = ${elb_url}
#     zone_id                = ${elb_zone_id}
#   }
# }
