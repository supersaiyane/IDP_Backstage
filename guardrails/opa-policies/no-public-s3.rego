package idp.s3

deny[msg] {
  input.resource.kind == "aws_s3_bucket"
  input.resource.spec.acl == "public-read"
  msg := "❌ Public S3 buckets are not allowed. Use private ACL with policies."
}
