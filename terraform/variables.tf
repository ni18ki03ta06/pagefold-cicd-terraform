variable "aws_region" {
  description = "AWS region where the infrastructure will be created"
  type        = string
  default     = "ap-southeast-2"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "public_key_path" {
  description = "Path to the SSH public key registered on the instance"
  type        = string
  default     = "../cicd-key.pub"
}

variable "ssh_cidr" {
  description = "CIDR allowed to SSH, e.g. 1.2.3.4/32"
  type        = string
  default     = "0.0.0.0/0"
}
