resource "aws_s3_bucket" "sample_bucket" {
  bucket = var.bucket_name
  tags = {
    Name = "s3-${terraform.workspace}"
  }
}

