variable "vpc_name" {
  description = "name of vpc"
  type        = string
}

variable "vpc_cidr" {
  description = "cidr block of vpc"
  type        = string
}

variable "subnet_name" {
  description = "name of subnet"
  type        = string
}

variable "subnet_cidr" {
  description = "cidr block of subnet"
  type        = string
}
variable "ami" {
  description = "ami of instance"
  type        = string
}

variable "instance_type" {
  description = "type of instance"
  type        = string
}
variable "instance_name" {
  description = "name of the instance"
  type        = string
}
variable "bucket_name" {
  description = "name of s3 bucket"
  type        = string
}

