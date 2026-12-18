variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "project_name" {
  type    = string
  default = "three-tier-lab"
}

variable "alert_email" {
  type        = string
  default     = ""
  description = "Email address for CloudWatch/SNS alerts"
}
