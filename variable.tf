variable "ami" {
    type = string
    description = "ami"
    default = "ami-0639df93102b03fec"
  
}

variable "instance_type" {
    type = string
    description = "instance type"
    default = "t3.micro"
  
}

variable "key_name" {
    type = string
    description = "key pair"
    default = "mykeypair"
  
}

variable "environment" {
    type = string
    description = "environment"
    default = "uat"
  
}

variable "subnet_ids" {
    type = list(string)
    description = "subnet"
    default = [ "subnet-03929eb78c32159e2","subnet-0c6ac28bc0bff47e9","subnet-08620f0bc9b9bccf1" ]
  
}