resource "aws_instance" "example" {
  count         = length(var.instances)
  ami           = "ami-0220d79f3f480ecf5"
  instance_type = "t3.micro"

  tags = {
    Name        = var.instances[count.index]
    Project     = "roboshop"
    Environment = "dev"
    Terraform   = "true"
  }
}