output "lambda_function_url" {
  description = "Unauthenticated URL created by the intentional risk fixture. Do not deploy this lab."
  value       = aws_lambda_function_url.public.function_url
}
