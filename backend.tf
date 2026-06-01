terraform {
  backend "s3" {
    bucket = "eks-cluster-backup-aman"
    # Use workspace_key_prefix to separate state per workspace instead of
    # interpolating terraform.workspace (not allowed in backend config).
    workspace_key_prefix = "env"
    key    = "terraform.tfstate"
    use_lockfile = true
    region = "ap-south-1"
  }
}
