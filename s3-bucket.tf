resource "aws_s3_bucket" "kilbha_s3_bucket" {
  bucket = "kilbha-s3-bucket"

  tags = {
    Name = "kilbha-s3-bucket"
  }
}