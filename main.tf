module "vpc" {
  source         = "./vpc"
  vpc_name       = var.vpc_name
  vpc_cidr       = var.vpc_cidr
  public_subnet  = var.public_subnet
  private_subnet = var.private_subnet
}
module "eks" {
  source               = "./eks"
  cluster_name         = var.cluster_name
  subnet_ids           = values(module.vpc.private_subnets)[*].id
  worker_instance_type = var.worker_instance_type
  eks_version          = var.eks_version
  user_admin_arn       = var.user_admin_arn
}