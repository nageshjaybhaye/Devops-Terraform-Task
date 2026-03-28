region      = "ap-south-1"
environment = "hcin-uat"

vpc_conf = {
  vpc = {
    cidr_vpc = "10.10.0.0/16"
    additional_tags = {
      Environment = "UAT"
    }
  }
  nat_gateway = {
    additional_tags = {
      Environment = "UAT"
    }
  }
  subnets = {
    public_subnets = {
      name = "public-subnet"
      cidr = [
        "10.10.0.0/20",
        "10.10.16.0/20",
        "10.10.32.0/20",
      ]
      additional_tags = {
        Environment = "UAT"
        Tier        = "public-subnet"
      }
    }
    private_app_subnets = {
      name = "private-app-subnet"
      cidr = [
        "10.10.48.0/20",
        "10.10.64.0/20",
        "10.10.80.0/20",
      ]
      additional_tags = {
        Environment = "UAT"
        Tier        = "private-app-subnet"
      }
    }
    private_db_subnets = {
      name = "private-db-subnet"
      cidr = [
        "10.10.96.0/20",
        "10.10.112.0/20",
        "10.10.128.0/20"
      ]
      additional_tags = {
        Environment = "UAT"
        Tier        = "private-db-subnet"
      }
    }
  }
}

ec2_conf = {
  data = {
    most_recent = true
    owners      = ["amazon"]
    filter = {
      name   = "name"
      values = ["amzn2-ami-hvm-*-x86_64-gp2"]
    }
  }
  iam = {
    iam_role = {
      iam_role_name = "ec2-role"
    }
    iam_policy = {
      iam_policy_name = "ec2-custom-policy"
    }
    iam_instance_profile = {
      iam_instance_profile_name = "ec2-instance-profile"
    }
  }
  auto_scaling = {
    project = "hcin"
    security_group = {
      ingress = {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
      }
      ingress_ssh = {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
      }
      egress = {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
    }
  }
  ec2_instance = {
    name           = "app-server"
    instance_count = 1
    instance_type  = "t3.micro"
    monitoring     = false
    metadata_options = {
      http_endpoint = "enabled"
      http_tokens   = "required"
    }
    root_block_device = {
      root_volume_size = 20
      root_volume_type = "gp3"
      encrypted        = true
    }
  }
  security_group = {
    security_group_name = "ec2-sg"
    http_port           = 80
    https_port          = 443
    ssh_port            = 22
    protocol            = "tcp"
    ssh_cidr_blocks     = ["0.0.0.0/0"]
    egress = {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }
}

s3_conf = {
  s3_bucket = "app-bucket"
  additional_tags = {
    Purpose = "Application Storage"
  }
  bucket_encryption = {
    is_enabled    = true
    create_cmk    = true
    sse_algorithm = "aws:kms"
  }
  s3_cmk = {
    cmk_name                = "s3-cmk"
    cmk_description         = "KMS key for S3 bucket encryption"
    deletion_window_in_days = 10
    enable_key_rotation     = true
    additional_tags = {
      Purpose = "S3 Encryption"
    }
  }
  block = {
    block_public_acls       = true
    block_public_policy     = true
    ignore_public_acls      = true
    restrict_public_buckets = true
  }
  versioning_status = "Enabled"
  static_website = {
    enable         = false
    index_document = "index.html"
    error_document = "error.html"
  }
  lifecycle_rules = {
    rule_name     = "transition-rule"
    is_enabled    = "Enabled"
    filter_prefix = ""
    current_version_objects = {
      transition_days          = 30
      transition_storage_class = "STANDARD_IA"
      expiration_days          = 90
    }
    non_current_version_objects = {
      transition_days          = 30
      transition_storage_class = "STANDARD_IA"
      expiration_days          = 60
    }
  }
}
