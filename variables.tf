variable "aws_region" {
  description = "AWS Region used only if this lab is deliberately deployed."
  type        = string
  default     = "ap-northeast-1"
}

variable "function_name" {
  description = "Name for the intentionally vulnerable Lambda fixture."
  type        = string
  default     = "ops-agent-code-risk-lab"
}
