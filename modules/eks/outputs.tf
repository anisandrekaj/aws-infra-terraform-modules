##############################################################################
# Module: eks — Outputs
##############################################################################

output "cluster_id" {
  description = "ID of the EKS cluster."
  value       = aws_eks_cluster.this.id
}

output "cluster_name" {
  description = "Name of the EKS cluster."
  value       = aws_eks_cluster.this.name
}

output "cluster_arn" {
  description = "ARN of the EKS cluster."
  value       = aws_eks_cluster.this.arn
}

output "cluster_endpoint" {
  description = "API server endpoint URL for the EKS cluster."
  value       = aws_eks_cluster.this.endpoint
}

output "cluster_certificate_authority" {
  description = "Base64-encoded certificate authority data for the cluster."
  value       = aws_eks_cluster.this.certificate_authority[0].data
  sensitive   = true
}

output "cluster_version" {
  description = "Kubernetes version of the cluster."
  value       = aws_eks_cluster.this.version
}

output "oidc_provider_arn" {
  description = "ARN of the OIDC provider. Used to create IRSA IAM roles."
  value       = var.enable_irsa ? aws_iam_openid_connect_provider.this[0].arn : null
}

output "oidc_provider_url" {
  description = "URL of the OIDC provider (without https://)."
  value       = var.enable_irsa ? replace(aws_iam_openid_connect_provider.this[0].url, "https://", "") : null
}

output "node_group_arns" {
  description = "Map of node group name → ARN."
  value       = { for k, v in aws_eks_node_group.this : k => v.arn }
}

output "cluster_security_group_id" {
  description = "ID of the security group attached to the EKS cluster control plane."
  value       = aws_security_group.cluster.id
}

output "node_security_group_id" {
  description = "ID of the security group attached to the worker nodes."
  value       = aws_security_group.nodes.id
}
