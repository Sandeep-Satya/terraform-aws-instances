variable "ami_id" {
  description = "The AMI ID to use for the EC2 instance."
  type        = string
}

variable "instance_type" {
  description = "instance type for each environment."
  type        = string
  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "Invalid instance type. Allowed types are t3.micro, t3.small, t3.medium"
  }
}

variable "sg_ids" {
   type = list
}

variable "common_tags" {
  description = "A map of common tags to apply to all resources."
  type        = map
}