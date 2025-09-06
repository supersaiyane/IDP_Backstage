package idp.labels

required_labels := {"owner", "team", "environment", "cost-center"}

deny[msg] {
  input.resource.metadata.labels[label] == ""
  required_labels[label]
  msg := sprintf("❌ Missing required label: %s", [label])
}
