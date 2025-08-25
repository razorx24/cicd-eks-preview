data "aws_iam_user" "admin" {
  user_name = "admin"
}

data "aws_availability_zones" "available" {}