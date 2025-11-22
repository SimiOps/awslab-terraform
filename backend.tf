terraform {
  backend "s3" {
    # Required: S3 bucket name where Terraform state will be stored
    bucket = "cslab-s3-bucket-state"
    
    # Required: Path to the state file within the bucket
    key = "cslab-cluster/terraform.tfstate"
    
    # Required: AWS region where the S3 bucket is located
    region = "us-east-1"
    
    # Required: Enable server-side encryption for the state file
    encrypt = true

  }
}
