package idp.quotas.ec2

max_instances_per_team = 5

deny[msg] {
  input.resource.kind == "aws_instance"
  count(input.existing.resources[_]) > max_instances_per_team
  msg := sprintf("❌ EC2 quota exceeded: Max %d instances per team allowed.", [max_instances_per_team])
}
