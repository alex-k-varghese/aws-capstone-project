resource "aws_lambda_function" "file_processor" {
  filename      = "${path.module}/lambda.zip"
  function_name = var.lambda_function_name
  role          = aws_iam_role.lambda_role.arn
  handler       = "lambda_function.lambda_handler"
  runtime       = var.lambda_runtime

  source_code_hash = filebase64sha256("${path.module}/lambda.zip")

  environment {
    variables = {
      ENVIRONMENT = var.environment
    }
  }

  timeout = 60

  tags = {
    Environment = var.environment
  }
}

resource "aws_lambda_permission" "allow_s3" {
  statement_id  = "AllowExecutionFromS3Bucket"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.file_processor.function_name
  principal     = "s3.amazonaws.com"
  source_arn    = aws_s3_bucket.file_bucket.arn
}
