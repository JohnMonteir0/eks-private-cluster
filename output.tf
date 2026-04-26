output "eks_endpoint" {
  value = module.eks_bottlerocket.cluster_endpoint
}

output "eks_sg" {
  value = module.eks_bottlerocket.cluster_security_group_id
}