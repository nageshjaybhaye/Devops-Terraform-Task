//====================================================================================\\
//                                 Creation of IAM ROLE                               \\
//====================================================================================\\

resource "aws_iam_role" "ec2_iam_role" {
  # Define the name of the IAM role for the EC2 server.
  name = "${var.environment}-${var.ec2_conf.iam.iam_role.iam_role_name}"

  # Define the assume role policy for the IAM role.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })

  # Specify tags for the IAM role.
  tags = {
    ENV  = var.environment
    Name = "${var.environment}-${var.ec2_conf.iam.iam_role.iam_role_name}"
  }
}

resource "aws_iam_policy" "custom_policy" {
  # Define the name and description of the custom IAM policy.
  name        = var.ec2_conf.iam.iam_policy.iam_policy_name
  description = "Custom IAM policy for EC2 instances"

  # Define the policy document for the custom IAM policy.
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ec2:*",
          "iam:*",
          "ssm:*",
          "ssmmessages:*"
          // Add more actions as needed
        ]
        Resource = "*"
        //or
        //
        // Add condition to restrict access as per your business requirements
        Condition = {
          // Add appropriate conditions here  "IpAddress": {"aws:SourceIp": "203.0.113.0/24"}
          //This condition ensures that the actions allowed by the policy are only permitted when the request originates from the specified IP address range.
        }
      },
    ]
  })
}

# Attach the custom IAM policy to the IAM role.
resource "aws_iam_role_policy_attachment" "ec2_iam_policy_attachment" {
  role       = aws_iam_role.ec2_iam_role.id
  policy_arn = aws_iam_policy.custom_policy.arn
}

# Create an IAM instance profile and associate it with the IAM role.
resource "aws_iam_instance_profile" "ec2_instance_profile" {
  name = var.ec2_conf.iam.iam_instance_profile.iam_instance_profile_name
  role = aws_iam_role.ec2_iam_role.name
}
