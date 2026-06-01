variable "vpc_name" {
  type = string
}
variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}
variable "public_subnet" {
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
  default = {
    "subnet1" = {
      cidr_block        = "10.0.1.0/24"
      availability_zone = "ap-south-1a"
    }
    "subnet2" = {
      cidr_block        = "10.0.2.0/24"
      availability_zone = "ap-south-1b"
    }
    "subnet3" = {
      cidr_block        = "10.0.3.0/24"
      availability_zone = "ap-south-1c"
    }
  }
}
variable "private_subnet" {
  type = map(object({
    cidr_block        = string
    availability_zone = string
  }))
  default = {
    "subnet1" = {
      cidr_block        = "10.0.10.0/24"
      availability_zone = "ap-south-1a"
    }
    "subnet2" = {
      cidr_block        = "10.0.11.0/24"
      availability_zone = "ap-south-1b"
    }
    "subnet3" = {
      cidr_block        = "10.0.12.0/24"
      availability_zone = "ap-south-1c"
    }
  }
}

