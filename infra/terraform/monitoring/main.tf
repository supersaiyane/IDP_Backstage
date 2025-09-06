provider "aws" {
  region = var.region
}

variable "region" {
  type    = string
  default = "us-east-1"
}

# Example: Create a CloudWatch log group
resource "aws_cloudwatch_log_group" "idp" {
  name              = "/idp/observability"
  retention_in_days = 30
}

output "log_group_name" {
  value = aws_cloudwatch_log_group.idp.name
}
