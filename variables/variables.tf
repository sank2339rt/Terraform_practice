variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  default     = "ami-0220d79f3f480ecf5"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  /*  */default     = "t3.micro"
}

variable "ec2_tags" {
  description = "Tags to apply to the EC2 instance"
  type        = map(string)
  default = {
    Name        = "variables-demo"
    Project     = "roboshop"
    Terraform   = "true"
    Environment = "dev"
  }
}

variable "sg_name" {
  description = "Security group name"
  type        = string
  default     = "allow-all-terraform"
}

variable "sg_description" {
  description = "Security group description"
  type        = string
  default     = "Allow TLS inbound traffic and all outbound traffic"
}

variable "sg_from_port" {
  description = "Security group from port for ingress/egress"
  type        = number
  default     = 0
}

variable "sg_to_port" {
  description = "Security group to port for ingress/egress"
  type        = number
  default     = 0
}

variable "cidr_blocks" {
  description = "CIDR blocks for egress"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "sg_tags" {
  description = "Tags for the security group"
  type        = map(string)
  default = {
    Name        = "allow-all-terraform"
    Project     = "roboshop"
    Terraform   = "true"
    Environment = "dev"
  }
}
