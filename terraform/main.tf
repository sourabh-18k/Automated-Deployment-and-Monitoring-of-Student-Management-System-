

resource "aws_s3_bucket" "example" {
  bucket = "sms-example-bucket-${random_id.bucket_id.hex}"
  acl    = "private"
}

resource "random_id" "bucket_id" {
  byte_length = 4
}
