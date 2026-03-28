variable "environment" {
  description = "Environment tag"
}

variable "ec2_conf" {
  description = "Configuration object for EC2 instances"
}

variable "vpc_conf" {
  description = "VPC related attributes"
}

variable "vpc_id" {
  description = "ID of the VPC"
}

variable "public_subnet_ids" {
  description = "IDs of public subnets"
}

variable "private_subnet_ids" {
  description = "IDs of private subnets"
}

variable "environment_tag" {
  description = "Environment tag"
}

variable "private_subnet_list" {
  description = "List of private subnet IDs"
}
