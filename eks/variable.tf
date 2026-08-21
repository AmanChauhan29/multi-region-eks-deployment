variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}
variable "eks_version" {
  description = "EKS version to use for the cluster"
  type        = string
  default     = "1.35"
}
variable "subnet_ids" {
  description = "List of subnet IDs for the EKS cluster"
  type        = list(string)
}
variable "worker_instance_type" {
  description = "EC2 instance type for EKS worker nodes"
  type        = string
  default     = "t3.medium"
}
# variable "enable_irsa" {
#   description = "Enable IAM Roles for Service Accounts (IRSA)"
#   type        = bool
# }
variable "user_admin_arn" {
  description = "ARN of the IAM user or role to be granted admin access to the EKS cluster"
  type        = string
}