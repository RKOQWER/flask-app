output "cluster_endpoint" {
  description = "EKS Kubernetes API server endpoint"
  value       = aws_eks_cluster.main.endpoint
}

output "node_ips" {
  description = "List of worker node private IP addresses (not directly available via EKS node group resource)"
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

output "cluster_version" {
  description = "Kubernetes version running on the EKS cluster"
  value       = aws_eks_cluster.main.version
}

output "vpc_id" {
  description = "ID of the VPC created for the cluster"
  value       = aws_vpc.main.id
}

output "subnet_ids" {
  description = "List of subnet IDs used by the EKS cluster"
  value       = [aws_subnet.subnet_a.id, aws_subnet.subnet_b.id]
}

output "db_endpoint" {
  description = "RDS PostgreSQL instance endpoint"
  value       = aws_db_instance.postgres.endpoint
}

output "db_port" {
  description = "RDS PostgreSQL instance port"
  value       = aws_db_instance.postgres.port
}

output "db_name" {
  description = "Name of the PostgreSQL database"
  value       = aws_db_instance.postgres.db_name
}

output "node_group_arn" {
  description = "ARN of the EKS node group"
  value       = aws_eks_node_group.main.arn
}

output "node_group_status" {
  description = "Status of the EKS node group"
  value       = aws_eks_node_group.main.status
}