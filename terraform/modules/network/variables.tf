variable "project_name" {
  type        = string
  description = "Prefix used for VPC and subnet names"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.20.0.0/16"
  description = "CIDR block for the 3-tier VPC"
}

variable "azs" {
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
  description = "Two Availability Zones for multi-AZ resilience"
}
