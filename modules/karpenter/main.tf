resource "kubernetes_namespace" "karpenter" {
  metadata { name = "karpenter" }
}

resource "helm_release" "karpenter" {
  name       = "karpenter"
  repository = "https://charts.karpenter.sh"
  chart      = "karpenter"
  namespace  = kubernetes_namespace.karpenter.metadata[0].name
  create_namespace = false

  values = [
    yamlencode({
      settings = {
        clusterName = var.cluster_name
        clusterEndpoint = var.cluster_endpoint
      }
    })
  ]
  depends_on = [kubernetes_namespace.karpenter]
}

resource "kubernetes_manifest" "provisioner_x86" {
  manifest = yamldecode(file("${path.module}/provisioner-x86.yaml"))
  depends_on = [helm_release.karpenter]
}

resource "kubernetes_manifest" "provisioner_arm64" {
  manifest = yamldecode(file("${path.module}/provisioner-arm64.yaml"))
  depends_on = [helm_release.karpenter]
}

# Minimal IRSA role is created by the EKS module; if you need a dedicated role create it here and annotate SA.
output "karpenter_role_arn" {
  value = "IRSA role must be created if desired; this POC uses helm chart defaults with IRSA."
}
