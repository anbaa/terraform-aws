variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "ap-southeast-2"
}

variable "instance_name" {
  description = "EC2 Name tag"
  type        = string
  default     = "ms_webserver1"
}

variable "ami_id" {
  description = "AMI ID"
  type        = string
  default     = "ami-asdfasd123124132"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "m5.large"
}

variable "vpc_id" {
  description = "Existing VPC ID"
  type        = string
  default     = "vpc-2342432"
}

variable "security_group_name" {
  description = "Existing Security Group name (must exist in the VPC)"
  type        = string
  default     = "sg-2343431123"
}

variable "root_volume_size_gb" {
  description = "Root volume size (GB)"
  type        = number
  default     = 8
}