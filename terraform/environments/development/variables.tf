variable "enable_cloud_resources" { type = bool; default = false; description = "Explicit cost guard; true allows AWS resources." }
variable "confirmation" { type = string; default = ""; description = "Must equal CREATE-INFRARELAY for cloud plans." }
variable "aws_region" { type = string; default = "us-east-1" }
variable "environment" { type = string; default = "development" }
variable "vpc_cidr" { type = string; default = "10.42.0.0/16" }
variable "node_instance_types" { type = list(string); default = ["t3.medium"]; validation { condition = alltrue([for size in var.node_instance_types : contains(["t3.small", "t3.medium", "t3.large"], size)]); error_message = "Only portfolio-safe node sizes are allowed." } }
