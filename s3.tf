resource "aws_s3_bucket" "file_bucket" {
  bucket = var.s3_bucket_name

  tags = {
    Name        = "student-file-upload-bucket"
    Environment = var.environment
  }
}

resource "aws_s3_bucket_versioning" "file_bucket_versioning" {
  bucket = aws_s3_bucket.file_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_notification" "file_bucket_notification" {
  bucket      = aws_s3_bucket.file_bucket.id
  depends_on  = [aws_lambda_permission.allow_s3]

  lambda_function {
    lambda_function_arn = aws_lambda_function.file_processor.arn
    events              = ["s3:ObjectCreated:*"]
    filter_prefix       = ""
    filter_suffix       = ""
  }
}
