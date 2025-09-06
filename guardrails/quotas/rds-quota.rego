package idp.quotas.rds

max_rds_per_team = 3

deny[msg] {
  input.resource.kind == "aws_db_instance"
  count(input.existing.resources[_]) > max_rds_per_team
  msg := sprintf("❌ RDS quota exceeded: Max %d instances per team allowed.", [max_rds_per_team])
}
