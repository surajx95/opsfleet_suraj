output "cluster_name" {
  value = module.eks.cluster_name
}

output "karpenter_role_arn" {
  value = module.karpenter.karpenter_role_arn
}
