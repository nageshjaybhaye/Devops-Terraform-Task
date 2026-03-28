# AWS Infrastructure Terraform

This Terraform configuration deploys a complete AWS infrastructure including VPC, EC2 instances, and S3 bucket.

## Architecture

- **VPC**: Custom VPC with public and private subnets across multiple availability zones
- **EC2**: Auto-scaling EC2 instances with IAM roles and security groups
- **S3**: Encrypted S3 bucket with lifecycle policies and versioning

## Prerequisites

- Terraform >= 0.15.0
- AWS CLI configured with appropriate credentials
- AWS Provider >= 4.33.0

## Quick Start

1. **Initialize Terraform**
   ```bash
   terraform init
   ```

2. **Review the plan**
   ```bash
   terraform plan
   ```

3. **Apply the configuration**
   ```bash
   terraform apply
   ```

4. **Destroy resources**
   ```bash
   terraform destroy
   ```

## Configuration

Edit `terraform.tfvars` to customize:

- **region**: AWS region (default: `ap-south-1`)
- **environment**: Environment name (default: `hcin-uat`)
- **vpc_conf**: VPC and subnet CIDR blocks
- **ec2_conf**: EC2 instance type, AMI, security groups, IAM roles
- **s3_conf**: S3 bucket name, encryption, lifecycle rules

## Module Structure

```
.
├── main.tf              # Root module
├── variables.tf         # Variable definitions
├── terraform.tfvars     # Variable values
└── modules/
    ├── vpc/            # VPC, subnets, NAT gateway
    ├── ec2/            # EC2 instances, security groups, IAM
    └── s3/             # S3 bucket, encryption, policies
```

## Outputs

After deployment, Terraform outputs:
- VPC ID and subnet IDs
- EC2 instance IDs and private IPs
- S3 bucket name and ARN

## Security Features

- EC2 instances use IMDSv2 (metadata tokens required)
- S3 bucket encrypted with KMS
- Private subnets for application tier
- Security groups with minimal required access
- IAM roles with least privilege

## Notes

- Default instance type is `t3.micro` (free tier eligible in ap-south-1)
- S3 bucket has versioning and lifecycle policies enabled
- NAT gateway deployed for private subnet internet access
