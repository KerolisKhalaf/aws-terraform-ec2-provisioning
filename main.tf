# 1. Security Group
resource "aws_security_group" "web_sg" {
  name        = "ec2-web-sg"
  description = "Allow SSH and HTTP traffic"

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # في البيئات الحقيقية يفضل وضع الـ IP الخاص بك فقط
  }

  ingress {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "web-security-group"
  }
}

# 2. IAM Basics (Optional but recommended)
resource "aws_iam_role" "ec2_role" {
  name = "ec2_basic_read_only_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

# ربط الـ Role بـ Policy للقراءة فقط كمثال
resource "aws_iam_role_policy_attachment" "readonly_attach" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}

# إنشاء الـ Instance Profile اللي بيتحط جواه الـ Role عشان الـ EC2 يشوفه
resource "aws_iam_instance_profile" "ec2_profile" {
  name = "ec2_profile_project"
  role = aws_iam_role.ec2_role.name
}

# 3. EC2 Instance
resource "aws_instance" "web_server" {
  ami                  = var.ami_id
  instance_type        = var.instance_type
  security_groups      = [aws_security_group.web_sg.name]
  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  tags = {
    Name = "Terraform-Lab-Instance"
  }
}