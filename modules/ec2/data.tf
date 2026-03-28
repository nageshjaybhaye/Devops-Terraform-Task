# Define a data source for fetching information about an AWS AMI.
data "aws_ami" "amazon_linux" {
  # Specify whether to fetch the most recent AMI.
  most_recent = var.ec2_conf.data.most_recent

  # Specify the owners of the AMI to filter the search.
  owners = var.ec2_conf.data.owners

  # Define a filter to narrow down the search for the AMI.
  filter {
    # Specify the name of the filter (e.g., "name", "architecture", etc.).
    name = var.ec2_conf.data.filter.name

    # Specify the values to filter by (e.g., "Amazon Linux 2", "x86_64", etc.).
    values = var.ec2_conf.data.filter.values
  }
}
