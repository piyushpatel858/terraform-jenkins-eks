variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "private_subnets" {
  description = "Private subnets inside the VPC"
  type        = list(string)
}

variable "public_subnets" {
  description = "Public subnets inside the VPC"
  type        = list(string)
}
