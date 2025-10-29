# Terraform configuration for a virtual machine

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define variables
variable "instance_type" {
  description = "The type of instance to provision"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "The AMI to use for the instance"
  type        = string
  default     = "ami-0c02fb55956c7d316" # Amazon Linux 2 AMI
}

# Virtual Machine Resource (AWS EC2 Instance)
resource "aws_instance" "virtual_machine" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "terraform-vm"
  }
}

# Output the instance ID
output "instance_id" {
  value = aws_instance.virtual_machine.id
}

# Output the public IP
output "public_ip" {
  value = aws_instance.virtual_machine.public_ip
}
