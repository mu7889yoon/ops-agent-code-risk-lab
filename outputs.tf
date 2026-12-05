output "lambda_function_url" {
  description = "URL for the Lambda function."
  value       = aws_lambda_function_url.public.function_url
}
