provider "aws" {
  region = var.region
}

# the kubernetes & helm providers are configured to read outputs from EKS module
provider "kubernetes" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority)
  token                  = module.eks.cluster_token
  load_config_file       = false
}

provider "helm" {
  kubernetes {
    host                   = module.eks.cluster_endpoint
    token                  = module.eks.cluster_token
    cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority)
  }
}
