variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "AMI ID for Ubuntu Server"
  type        = string
  default     = "ami-0e2c8caa4b6378d8c" # Ubuntu 24.04 LTS في us-east-1 (تأكد من تحديثه حسب الـ region)
}