#creating s3 bucket
resource "aws_s3_bucket" "mybucker" {
  bucket = var.bucketname
}

#ownership control
resource "aws_s3_bucket_ownership_controls" "example" {
  bucket = aws_s3_bucket.mybucker.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

#make bucket public

resource "aws_s3_bucket_public_access_block" "example" {
  bucket = aws_s3_bucket.mybucker.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}
resource "aws_s3_bucket_acl" "example" {
  depends_on = [
    aws_s3_bucket_ownership_controls.example,
    aws_s3_bucket_public_access_block.example,
  ]

  bucket = aws_s3_bucket.mybucker.id
  acl    = "public-read"
}

#to store object in aws

resource "aws_s3_object" "index" {
  bucket = aws_s3_bucket.mybucker.id
  key    = "index.html"
  source = "index.html"
  acl = "public-read"
  content_type = "text/html"
}

resource "aws_s3_object" "error" {
  bucket = aws_s3_bucket.mybucker.id
  key    = "error.html"
  source = "error.html"
  acl = "public-read"
  content_type = "text/html"
}
resource "aws_s3_object" "profile" {
  bucket = aws_s3_bucket.mybucker.id
  key    = "image.png"
  source = "image.png"
  acl = "public-read"
}
#to run static website

resource "aws_s3_bucket_website_configuration" "website" {
  bucket = aws_s3_bucket.mybucker.id 

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }

  depends_on = [ aws_s3_bucket_acl.example ]
}