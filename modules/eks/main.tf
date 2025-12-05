module "eks_cluster" {
  source  = "terraform-aws-modules/eks/aws"
  version = ">= 20.0"

  cluster_name    = var.cluster_name
  cluster_version = "1.33"

  vpc_id     = var.vpc_id
  subnet_ids = var.private_subnets

  eks_managed_node_groups = {
    bootstrap = {
      desired_capacity = 1
      min_size = 1
      max_size = 2
      instance_types = ["t3.small"]
    }
  }

  enable_irsa = true
  tags = var.tags
}

# expose important outputs for other modules
output "cluster_name" { value = module.eks_cluster.cluster_id }
output "cluster_endpoint" { value = module.eks_cluster.cluster_endpoint }
output "cluster_certificate_authority" { value = module.eks_cluster.cluster_certificate_authority_data }
output "cluster_token" { value = module.eks_cluster.cluster_auth[0].token } # some module versions differ
output "oidc_provider_arn" { value = module.eks_cluster.oidc_provider_arn }
output "node_role_arn" { value = module.eks_cluster.node_groups["bootstrap"].iam_role_arn }
