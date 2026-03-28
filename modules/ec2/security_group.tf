//====================================================================================\\
//                          Creation of Security group EC2                            \\
//====================================================================================\\

resource "aws_security_group" "ec2_sg" {
  # Define the name of the security group for the EC2 server.
  name = "${var.environment}-${var.ec2_conf.security_group.security_group_name}"

  # Define the description of the security group.
  description = "Allow TLS inbound traffic"

  # Specify the VPC ID where the security group will be created.
  vpc_id = var.vpc_id

  # Define ingress rules for allowing inbound traffic.
  ingress {
    description = "HTTP from VPC"
    from_port   = var.ec2_conf.security_group.http_port
    to_port     = var.ec2_conf.security_group.http_port
    protocol    = var.ec2_conf.security_group.protocol
    cidr_blocks = [var.vpc_conf.vpc.cidr_vpc]
  }
  ingress {
    description = "SSH from VPC"
    from_port   = var.ec2_conf.security_group.ssh_port
    to_port     = var.ec2_conf.security_group.ssh_port
    protocol    = var.ec2_conf.security_group.protocol
    cidr_blocks = var.ec2_conf.security_group.ssh_cidr_blocks
  }
  ingress {
    description = "HTTPS from VPC"
    from_port   = var.ec2_conf.security_group.https_port
    to_port     = var.ec2_conf.security_group.https_port
    protocol    = var.ec2_conf.security_group.protocol
    cidr_blocks = [var.vpc_conf.vpc.cidr_vpc]
  }

  # Define egress rules for allowing outbound traffic.
  egress {
    from_port   = var.ec2_conf.security_group.egress.from_port
    to_port     = var.ec2_conf.security_group.egress.to_port
    protocol    = var.ec2_conf.security_group.egress.protocol
    cidr_blocks = var.ec2_conf.security_group.egress.cidr_blocks
  }

  # Specify tags for the security group.
  tags = {
    ENV  = var.environment
    Name = "${var.environment}-${var.ec2_conf.security_group.security_group_name}"
  }
}

//====================================================================================\\
//                    Creation of Security group Auto Scaling Group                   \\
//====================================================================================\\

# Define the security group for Launch Template 1
resource "aws_security_group" "lt_1_sg" {
  vpc_id = var.vpc_id                                                # ID of the VPC where the security group belongs
  name   = "${var.ec2_conf.auto_scaling.project}-app-security-group" # Name of the security group

  # Define ingress rules
  ingress {
    from_port   = var.ec2_conf.auto_scaling.security_group.ingress.from_port   # Start port for incoming traffic
    to_port     = var.ec2_conf.auto_scaling.security_group.ingress.to_port     # End port for incoming traffic
    protocol    = var.ec2_conf.auto_scaling.security_group.ingress.protocol    # Protocol for incoming traffic (e.g., TCP)
    cidr_blocks = var.ec2_conf.auto_scaling.security_group.ingress.cidr_blocks # CIDR blocks to allow incoming traffic from
  }
  ingress {
    from_port   = var.ec2_conf.auto_scaling.security_group.ingress_ssh.from_port   # Start port for incoming traffic
    to_port     = var.ec2_conf.auto_scaling.security_group.ingress_ssh.to_port     # End port for incoming traffic
    protocol    = var.ec2_conf.auto_scaling.security_group.ingress_ssh.protocol    # Protocol for incoming traffic (e.g., TCP)
    cidr_blocks = var.ec2_conf.auto_scaling.security_group.ingress_ssh.cidr_blocks # CIDR blocks to allow incoming traffic from
  }

  # Define egress rules
  egress {
    from_port   = var.ec2_conf.auto_scaling.security_group.egress.from_port   # Start port for outgoing traffic
    to_port     = var.ec2_conf.auto_scaling.security_group.egress.to_port     # End port for outgoing traffic
    protocol    = var.ec2_conf.auto_scaling.security_group.egress.protocol    # Protocol for outgoing traffic (e.g., TCP)
    cidr_blocks = var.ec2_conf.auto_scaling.security_group.egress.cidr_blocks # CIDR blocks to allow outgoing traffic to
  }

  # Define tags for the security group
  tags = {
    Name = "${var.ec2_conf.auto_scaling.project}-app-security-group" # Name tag
    ENV  = var.environment                                           # Environment tag
  }
}
