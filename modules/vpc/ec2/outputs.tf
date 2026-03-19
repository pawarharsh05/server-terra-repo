output "public1_ip" {
  value = aws_instance.public1.public_ip
}

output "private_ip" {
  value = aws_instance.private.private_ip
}