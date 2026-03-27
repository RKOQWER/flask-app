output "cluster_endpoint" {
  description = "EKS Kubernetes API server endpoint"
  value       = aws_eks_cluster.main.endpoint
}

output "node_ips" {
  description = "List of worker node private IP addresses (not directly available from node group; use data source or SSM for IPs)"
  value       = []
}

output "cluster_name" {
  description = "Name of the EKS cluster"
  value       = aws_eks_cluster.main.name
}

output "cluster_certificate_authority" {
  description = "Base64-encoded certificate authority data for the EKS cluster"
  value       = aws_eks_cluster.main.certificate_authority[0].data
  sensitive   = true
}

output "cluster_oidc_issuer" {
  description = "OIDC issuer URL for the EKS cluster (used for IRSA)"
  value       = aws_eks_cluster.main.identity[0].oidc[0].issuer
}

output "vpc_id" {
  description = "ID of the VPC created for the cluster"
  value       = aws_vpc.main.id
}

output "subnet_ids" {
  description = "List of subnet IDs used by the EKS cluster and RDS"
  value       = [aws_subnet.subnet_a.id, aws_subnet.subnet_b.id]
}

output "db_endpoint" {
  description = "Connection endpoint for the PostgreSQL RDS instance"
  value       = aws_db_instance.postgresql.endpoint
}

output "db_port" {
  description = "Port number of the PostgreSQL RDS instance"
  value       = aws_db_instance.postgresql.port
}

output "db_name" {
  description = "Name of the PostgreSQL database"
  value       = aws_db_instance.postgresql.db_name
}

output "db_username" {
  description = "Master username for the PostgreSQL RDS instance"
  value       = aws_db_instance.postgresql.username
  sensitive   = true
}