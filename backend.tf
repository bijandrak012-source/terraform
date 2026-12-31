# Remote state — must be literal values (Terraform backends cannot use variables).
# Create the bucket + DynamoDB table once (workflow does this automatically).

terraform {
  backend "s3" {
    bucket         = "tf-state-bijandrak012-source-day1"
    key            = "vpc/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "tf-state-lock-day1"
    encrypt        = true
  }
}
