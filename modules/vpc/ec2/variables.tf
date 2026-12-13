variable "vpc_id" {}
variable "public_1_id" {}
variable "public_2_id" {}
variable "private_id" {}

variable "ami" {
  default = "ami-0f58b397bc5c1f2e8"
}
variable "admin_cidr" {
  description = "Trusted administrator CIDR allowed to reach the public RDP jump hosts."
  type        = string
}
