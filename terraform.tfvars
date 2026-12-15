region = "us-east-1"
tags = {
  project = "demoeks"
}
ecr_repository_name     = "demoeks"
cluster_name            = "demoeks"
kubernetes_version      = "1.35"
node_kubernetes_version = "1.35"
enable_oidc             = true
vpc_name                = "eks-vpc"
vpc_cidr                = "10.0.0.0/16"
private_subnets         = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
public_subnets          = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]
system_node_group = {
  name           = "system"
  instance_types = ["t3.medium"]
  min_size       = 1
  max_size       = 3
  desired_size   = 1
  disk_size      = 30
}
user_node_group = {
  name           = "user"
  instance_types = ["t3.medium"]
  min_size       = 2 # the module ignores desired_size changes, so min_size forces the scale-up
  max_size       = 3
  desired_size   = 2
  disk_size      = 30
}
admin_principal_arns = [
  "arn:aws:iam::716145798645:user/mine-jenkins",
  "arn:aws:iam::716145798645:user/Zeel_admin",
]
