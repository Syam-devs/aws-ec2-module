variable "ami_id" {
    type = string
    description = "ami_id for ec2"
    default = "ami-09c813fb71547fc4f"
}

variable "instance_type" {
    type = string
    default = "t3.micro"

    validation {
    condition = contains(["t3.micro", "t3.small"], var.instance_type)
    error_message = "Invalid instance, it can be t3.micro or t3.small ."
  }
}

variable "sg_ids" {
    type = list
}

variable "tags" {
    type = map
}