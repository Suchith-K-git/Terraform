
# ============================================================
# OLD TERRAFORM CONFIGURATION (COMMENTED OUT)
# ============================================================

# terraform {
#   required_providers {
#     aws = {
#       source  = "hashicorp/aws"
#       version = "6.75.0"
#     }
#   }
# }


# ============================================================
# NEW TERRAFORM CONFIGURATION
# ============================================================

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }

  # Old backend configuration (DynamoDB locking)
  # backend "s3" {
  #   bucket         = "suchith-state-bucket"
  #   key            = "terraform.tfstate"
  #   region         = "ap-south-1"
  #   dynamodb_table = "suchith_state_table"
  # }

  # New backend configuration (S3 native locking)
  backend "s3" {
    bucket       = "suchith-state-bucket"
    key          = "terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
