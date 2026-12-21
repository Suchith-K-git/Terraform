resource "aws_dynamodb_table" "basic-dynamodb-table" {
  name         = "suchith_state_table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name = "suchith_state_table"
  }
}
