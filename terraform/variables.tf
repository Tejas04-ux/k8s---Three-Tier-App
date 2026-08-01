variable "aws_region" {
  description = "AWS region to create resources in"
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "Optional AWS CLI profile name (leave empty to use env credentials)"
  type        = string
  default     = ""
}

variable "vpc_cidr" {
  description = "CIDR for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "List of availability zones to use (order matters for subnet placement)"
  type        = list(string)
  default     = ["${var.aws_region}a", "${var.aws_region}b"]
}

variable "public_subnet_cidrs" {
  description = "List of public subnet CIDRs (one per AZ)"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "List of private subnet CIDRs (one per AZ)"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "instance_count" {
  description = "Number of EC2 instances to create"
  type        = number
  default     = 2
}

variable "instance_type" {
  description = "EC2 instance type for web servers"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID to use for EC2 instances (Ubuntu / Amazon Linux, etc.)"
  type        = string
  default     = ""
}

variable "key_name" {
  description = "Name for AWS key pair to create (or empty to skip key creation)"
  type        = string
  default     = "iac-key"
}

variable "public_key_path" {
  description = "Path to SSH public key on your machine (used to create aws_key_pair)"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "allowed_ssh_cidr" {
  description = "CIDR block allowed to SSH into EC2 (set to your IP/CIDR)"
  type        = string
  default     = "0.0.0.0/0"
}
