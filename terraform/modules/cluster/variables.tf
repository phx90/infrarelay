variable "name" { type = string }
variable "subnet_ids" { type = list(string) }
variable "node_instance_types" { type = list(string); default = ["t3.medium"] }
variable "tags" { type = map(string) }
