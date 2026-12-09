# A demo: no real AWS account is used. The provider runs with mock keys and
# never calls AWS, and terraform.tfstate below stands in for a database that
# already exists. See the README.
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region                      = "us-east-1"
  access_key                  = "mock"
  secret_key                  = "mock"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
}

resource "aws_db_instance" "orders" {
  identifier              = "orders-prod"
  engine                  = "postgres"
  engine_version          = "16.4"
  instance_class          = "db.t4g.medium"
  allocated_storage       = 50
  username                = "app"
  password                = "not-a-real-password"
  deletion_protection     = true
  skip_final_snapshot     = false
  storage_encrypted       = true
  backup_retention_period = 7
}

resource "aws_s3_bucket" "invoices" {
  bucket = "example-invoices-prod"
}
