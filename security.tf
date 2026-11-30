resource "aws_security_group" "devops_sg" {
  name        = "project4-devops-sg"
  description = "Security group for Project 4 EC2"
  vpc_id      = aws_vpc.devops_vpc.id

  ingress {
    description = "SSH access from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["152.56.177.17/32"]
  }

  ingress {
    description = "HTTP website access"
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
    Name = "project4-devops-sg"
  }
}
