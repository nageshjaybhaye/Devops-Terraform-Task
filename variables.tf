variable "region" {
  description = "AWS region to deploy the resources in"
}

variable "environment" {
  description = "Environment tag to be used. Ex: dev/qa/production"
}

variable "vpc_conf" {
  description = "All network related configurations such as: VPC CIDRs, Subnets, Internet Gateway, NAT configurations"
}

variable "ec2_conf" {
  description = "EC2 instance configuration"
}

variable "s3_conf" {
  description = "S3 bucket configuration"
}
