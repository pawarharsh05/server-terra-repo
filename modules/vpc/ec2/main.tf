resource "tls_private_key" "key" {
  algorithm = "RSA"
}

resource "aws_key_pair" "kp" {
  key_name   = "generated-key"
  public_key = tls_private_key.key.public_key_openssh
}

# SG Public-1 (Bastion)
resource "aws_security_group" "public1_sg" {
  vpc_id = var.vpc_id

  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }
}

# SG Public-2
resource "aws_security_group" "public2_sg" {
  vpc_id = var.vpc_id

  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }
}

# SG Private (ONLY Public-1 allowed)
resource "aws_security_group" "private_sg" {
  vpc_id = var.vpc_id

  ingress {
    from_port       = 3389
    to_port         = 3389
    protocol        = "tcp"
    security_groups = [aws_security_group.public1_sg.id]
  }
}

# EC2 Instances

resource "aws_instance" "public1" {
  ami           = var.ami
  instance_type = "t2.micro"

  subnet_id                   = var.public_1_id
  vpc_security_group_ids      = [aws_security_group.public1_sg.id]
  associate_public_ip_address = true
  key_name                    = aws_key_pair.kp.key_name
}

resource "aws_instance" "public2" {
  ami           = var.ami
  instance_type = "t3.micro"

  subnet_id                   = var.public_2_id
  vpc_security_group_ids      = [aws_security_group.public2_sg.id]
  associate_public_ip_address = true
  key_name                    = aws_key_pair.kp.key_name
}

resource "aws_instance" "private" {
  ami           = var.ami
  instance_type = "t3.micro"

  subnet_id              = var.private_id
  vpc_security_group_ids = [aws_security_group.private_sg.id]
  key_name               = aws_key_pair.kp.key_name
}