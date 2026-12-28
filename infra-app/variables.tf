variable "env" {
  description = "This is the Environment for My Infra"
  type = string
}

variable "bucket-name" {
  description = "This is the Bucket Name for my Infra"
  type = string
}

variable "instance_count" {
  description = "This is the number of EC2 Instance"
  type = number
}

variable "instance_type" {
  description = "This is the Instance Type for my app-Infra"
  type = string
}

variable "ec2_ami" {
  description = "This is the ami id for app Infra"
  type = string
}

variable "hash_key" {
  description = "This is the DynamoDb Hashkey"
  type = string
}