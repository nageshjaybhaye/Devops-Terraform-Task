//====================================================================================\\
//                                   Creation of EC2                                  \\
//====================================================================================\\

resource "aws_instance" "ec2_server" {
  # Define the number of EC2 instances to create based on the specified count.
  count = var.ec2_conf.ec2_instance.instance_count

  # Specify the AMI (Amazon Machine Image) for the EC2 instance.
  ami = data.aws_ami.amazon_linux.id

  # Specify the type of EC2 instance to launch.
  instance_type = var.ec2_conf.ec2_instance.instance_type

  # Specify the subnet ID where the EC2 instance will be launched.
  subnet_id = var.public_subnet_ids[0]

  # Specify the security group IDs associated with the EC2 instance.
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  # Specify the IAM instance profile for the EC2 instance.
  iam_instance_profile = aws_iam_instance_profile.ec2_instance_profile.name

  # Specify tags for the EC2 instance, including its name and environment.
  tags = {
    Name = "${var.ec2_conf.ec2_instance.name}-${count.index + 1}"
    ENV  = var.environment
  }

  # Specify metadata options for the EC2 instance.
  metadata_options {
    http_endpoint = var.ec2_conf.ec2_instance.metadata_options.http_endpoint
    http_tokens   = var.ec2_conf.ec2_instance.metadata_options.http_tokens
  }

  # Specify root block device configuration for the EC2 instance.
  root_block_device {
    volume_size = var.ec2_conf.ec2_instance.root_block_device.root_volume_size
    volume_type = var.ec2_conf.ec2_instance.root_block_device.root_volume_type
    encrypted   = var.ec2_conf.ec2_instance.root_block_device.encrypted
  }

  # Specify whether to enable detailed monitoring for the EC2 instance.
  monitoring = var.ec2_conf.ec2_instance.monitoring

  # Specify user data script for the EC2 instance.
  user_data = <<-EOF
    #!/bin/bash
    echo "User data script"
    # Add your user data script here
  EOF
}
