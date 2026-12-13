variable "region" {
  default = "ap-south-1"
}

variable "vpc_cidr" {
  default = "11.0.0.0/16"
}

variable "public_subnet_1_cidr" {
  default = "11.0.1.0/24"
}

variable "public_subnet_2_cidr" {
  default = "11.0.2.0/24"
}

variable "private_subnet_cidr" {
  default = "11.0.3.0/24"
}
variable "admin_cidr" {
  description = "Trusted administrator CIDR allowed to reach the public RDP jump hosts (use your public IP /32)."
  type        = string
}
