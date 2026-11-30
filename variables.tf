# Fayl 2 - Dəyişənlər
variable "region" {
  description = "AWS region"
  type        = string
  default     = "eu-north-1"
}

variable "vpc_cidr" {
  description = "VPC üçün IP aralığı"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "Subnet üçün IP aralığı"
  type        = string
  default     = "10.0.1.0/24"
}
