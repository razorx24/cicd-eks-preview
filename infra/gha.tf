# GitHub Actions OIDC (OpenID Connect) configuration for AWS
# This file sets up the necessary IAM resources for GitHub Actions to authenticate with AWS
# without storing long-term credentials

# OIDC Identity Provider for GitHub Actions
resource "aws_iam_openid_connect_provider" "github" {
  url             = "https://token.actions.githubusercontent.com"  # GitHub's OIDC endpoint
  client_id_list  = ["sts.amazonaws.com"]                         # AWS STS as the client
  thumbprint_list = ["6938fd4d98bab03faadb97b34396831e3780aea1"] # GitHub's certificate thumbprint
}

# IAM policy document for assuming the GitHub Actions role
data "aws_iam_policy_document" "gha_assume" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]  # Allow OIDC-based role assumption

    principals {
      type        = "Federated"
      identifiers = [aws_iam_openid_connect_provider.github.arn]  # Reference to the OIDC provider
    }

    # Condition: Token audience must be AWS STS
    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }

    # Condition: Repository must match the specified pattern
    condition {
      test     = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values = [
        "repo:${var.github_repository}:*"  # Allow all branches and tags from the repository
      ]
    }
  }
}

# IAM role that GitHub Actions can assume
resource "aws_iam_role" "github_actions" {
  name               = "github-actions-eks"
  assume_role_policy = data.aws_iam_policy_document.gha_assume.json
}

# IAM policy for ECR push permissions
resource "aws_iam_policy" "ecr_push" {
  name = "GithubEcrPushPolicy"
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      # Allow getting ECR authorization token
      { Effect = "Allow", Action = ["ecr:GetAuthorizationToken"], Resource = "*" },
      # Allow all ECR operations for pushing images
      { Effect = "Allow", Action = [
        "ecr:BatchCheckLayerAvailability", "ecr:CompleteLayerUpload", "ecr:CreateRepository",
        "ecr:DescribeRepositories", "ecr:BatchGetImage", "ecr:GetDownloadUrlForLayer",
        "ecr:InitiateLayerUpload", "ecr:PutImage", "ecr:UploadLayerPart", "ecr:DescribeImages"
      ], Resource = "*" }
    ]
  })
}

# IAM policy for basic EKS permissions
resource "aws_iam_policy" "eks_basic" {
  name = "GithubEksDescribePolicy"
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      # Allow describing EKS clusters for kubectl configuration
      { Effect = "Allow", Action = ["eks:DescribeCluster", "eks:ListClusters"], Resource = "*" }
    ]
  })
}

# Attach ECR push policy to the GitHub Actions role
resource "aws_iam_role_policy_attachment" "attach_ecr" {
  role       = aws_iam_role.github_actions.name
  policy_arn = aws_iam_policy.ecr_push.arn
}

# Attach EKS basic policy to the GitHub Actions role
resource "aws_iam_role_policy_attachment" "attach_eks" {
  role       = aws_iam_role.github_actions.name
  policy_arn = aws_iam_policy.eks_basic.arn
}
