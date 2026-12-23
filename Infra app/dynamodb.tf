resource "aws_dynamodb_table" "basic-dynamodb-table" {
  name         = "${var.env}-infra-app-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = "${var.env}-${var.dynamo_bucket_name}"
    Environment = var.env
    
  }
}
