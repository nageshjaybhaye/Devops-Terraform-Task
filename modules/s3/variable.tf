//====================================================================================\\
//                                    Variables                                       \\
//====================================================================================\\

variable "region" {
  description = "region for teh resources to be created"
}

variable "environment" {
  description = "Environment for the resources, will be used as resource name prefix"
}

variable "s3_conf" {
  description = "All s3 and related configurations"
}


