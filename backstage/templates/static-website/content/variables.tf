variable "application_name" {
  description = "Name of the application."
  type        = string
}

variable "aws_region" {
  description = "AWS region where application infrastructure will be deployed."
  type        = string
  default     = "us-east-1"
}

variable "domain_name" {
  description = "Apex domain name for the static website."
  type        = string
}

variable "tags" {
  description = "Additional tags to apply to application resources."
  type        = map(string)
  default     = {}
}