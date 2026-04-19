# S3 Bucket
resource "aws_s3_bucket" "s3_bucket" {
  bucket = "terra-s3-bucket-333"

  tags = {
    Name = "Terraform-S3-Bucket"
  }
}


resource "aws_s3_object" "upload_file_s3" {
  bucket = aws_s3_bucket.s3_bucket.id
  key    = "file.txt"
  source = "file.txt"

  etag = filemd5("file.txt")
}