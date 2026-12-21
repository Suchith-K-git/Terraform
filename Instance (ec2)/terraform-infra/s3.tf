resource "aws_s3_bucket" "remote_s3" {
  bucket = "suchith-state-bucket"

  tags = {
    Name        = "suchith-state-bucket"
  }
}
