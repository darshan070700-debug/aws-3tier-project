variable "project_name" {
  type = string
}

variable "asg_name" {
  type = string
}

variable "db_identifier" {
  type = string
}

variable "alert_email" {
  type        = string
  default     = ""
  description = "Optional email for SNS alarm notifications"
}
