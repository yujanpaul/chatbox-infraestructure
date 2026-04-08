# Uncomment and configure once you have an S3 bucket + DynamoDB lock table.
# terraform {
#   backend "s3" {
#     bucket         = "your-tf-state-bucket"
#     key            = "chatbot/dev/terraform.tfstate"
#     region         = "us-east-1"
#     dynamodb_table = "your-tf-lock-table"
#     encrypt        = true
#   }
# }
