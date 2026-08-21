variable "vpc_name" {
  type    = string
  default = "prod-eks"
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
variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = "prod"
}
variable "eks_version" {
  description = "EKS version to use for the cluster"
  type        = string
  default     = "1.34"
}
variable "worker_instance_type" {
  description = "EC2 instance type for EKS worker nodes"
  type        = string
  default     = "t3.medium"
}
# variable "enable_irsa" {
#   description = "Enable IAM Roles for Service Accounts (IRSA)"
#   type        = bool
#   default     = true
# }

variable "user_admin_arn" {
  description = "ARN of the IAM user or role to be granted admin access to the EKS cluster"
  type        = string
}