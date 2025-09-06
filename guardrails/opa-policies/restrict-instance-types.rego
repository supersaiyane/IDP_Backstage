package idp.ec2

allowed_instances := {"t3.micro", "t3.small", "t3.medium"}

deny[msg] {
  input.resource.kind == "aws_instance"
  not allowed_instances[input.resource.spec.instance_type]
  msg := sprintf("❌ Instance type %s is not allowed. Use approved instance types only.", [input.resource.spec.instance_type])
}
