package idp.quotas

# Example: max 3 RDS instances per team
deny[msg] {
  input.resource.kind == "aws_db_instance"
  count(input.existing.resources[_]) > 3
  msg := "❌ Quota exceeded: Only 3 RDS instances per team are allowed."
}
