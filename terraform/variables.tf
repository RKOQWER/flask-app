variable "region" {
  description = "AWS region where resources will be deployed"
  type        = string
  default     = "eu-north-1"
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = "ai-devops"
}

variable "environment" {
  description = "Deployment environment (e.g. staging, production)"
  type        = string
  default     = "staging"
}

variable "kubernetes_version" {
  description = "Kubernetes version to use for the EKS cluster"
  type        = string
  default     = "1.29"
}

variable "node_instance_type" {
  description = "EC2 instance type for EKS worker nodes"
  type        = string
  default     = "t3.medium"
}

variable "node_desired_size" {
  description = "Desired number of worker nodes in the EKS node group"
  type        = number
  default     = 2
}

variable "node_min_size" {
  description = "Minimum number of worker nodes in the EKS node group"
  type        = number
  default     = 1
}

variable "node_max_size" {
  description = "Maximum number of worker nodes in the EKS node group"
  type        = number
  default     = 4
}

variable "db_engine_version" {
  description = "PostgreSQL engine version for the RDS instance"
  type        = string
  default     = "15.4"
}

variable "db_instance_class" {
  description = "RDS instance class for the PostgreSQL database"
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "Initial allocated storage (in GB) for the RDS instance"
  type        = number
  default     = 20
}

variable "db_name" {
  description = "Name of the PostgreSQL database to create"
  type        = string
  default     = "flaskdb"
}

variable "db_username" {
  description = "Master username for the PostgreSQL RDS instance"
  type        = string
  default     = "flaskadmin"
}

variable "db_password" {
  description = "Master password for the PostgreSQL RDS instance (use a secrets manager in production)"
  type        = string
  sensitive   = true
  default     = "ChangeMeSecurely123!"
}