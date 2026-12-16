provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Application = var.application_name
      ManagedBy   = "Terraform"
    }
  }
}

# ACM certificates for CloudFront must be in us-east-1.
provider "aws" {
  alias  = "use1"
  region = "us-east-1"

  default_tags {
    tags = {
      Application = var.application_name
      ManagedBy   = "Terraform"
    }
  }
}