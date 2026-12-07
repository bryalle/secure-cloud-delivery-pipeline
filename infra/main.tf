resource "aws_s3_bucket" "app_data" {
  bucket = "devsecops-capstone-insecure-bucket-2026"
}

resource "aws_s3_bucket_acl" "app_data_acl" {
  bucket = aws_s3_bucket.app_data.id
  acl    = "public-read"
}

resource "aws_security_group" "web_sg" {
  name        = "insecure-web-sg"
  description = "Intentionally insecure security group for Week 1 Checkov testing"

  ingress {
    description = "Unrestricted SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}