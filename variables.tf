variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project prefix/name"
  type        = string
  default     = "eks-karpenter-demo"
}

variable "tags" {
  description = "Tags map"
  type        = map(string)
  default     = {
    ManagedBy = "Terraform"
  }
}
