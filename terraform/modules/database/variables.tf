variable "name" { type = string }
variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
variable "allowed_security_group_id" { type = string }
variable "instance_class" { type = string; default = "db.t4g.micro" }
variable "deletion_protection" { type = bool; default = true }
variable "tags" { type = map(string) }
