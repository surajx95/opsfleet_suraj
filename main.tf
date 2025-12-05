module "vpc" {
  source = "./modules/vpc"

  project_name = var.project_name
  tags         = var.tags
}

module "eks" {
  source = "./modules/eks"

  cluster_name     = "${var.project_name}-cluster"
  vpc_id           = module.vpc.vpc_id
  private_subnets  = module.vpc.private_subnets
  public_subnets   = module.vpc.public_subnets
  region           = var.region
  tags             = var.tags
}

module "karpenter" {
  source = "./modules/karpenter"

  cluster_name        = module.eks.cluster_name
  cluster_endpoint    = module.eks.cluster_endpoint
  oidc_provider_arn   = module.eks.oidc_provider_arn
  cluster_certificate_authority = module.eks.cluster_certificate_authority
  cluster_token       = module.eks.cluster_token
  vpc_id              = module.vpc.vpc_id
  private_subnets     = module.vpc.private_subnets
  tags                = var.tags
}
