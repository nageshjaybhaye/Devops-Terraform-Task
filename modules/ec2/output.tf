//====================================================================================\\
//                                      Outputs                                       \\
//====================================================================================\\

output "ec2_target_ids" {
  # Output the IDs of the EC2 instances created.
  value = aws_instance.ec2_server[*].id
}

output "ami_id" {
  # Output the ID of the fetched Amazon Machine Image (AMI).
  value = data.aws_ami.amazon_linux.id
}

output "ec2_arn" {
  # Output the ID of the fetched Amazon Machine Image (AMI).
  value = aws_instance.ec2_server[*].arn
}