# LabEksClusterRole ARN for learner lab
variable "lab_eks_cluster_role_arn" {
	description = "The ARN of the LabEksClusterRole to use for EKS cluster and node group."
	type        = string
}
# AWS 认证
variable "aws_access_key" { type = string, sensitive = true }
variable "aws_secret_key" { type = string, sensitive = true }
variable "aws_region"     { type = string, default = "ap-east-1" }

# Azure 认证
variable "azure_subscription_id" { type = string, sensitive = true }
variable "azure_tenant_id"       { type = string, sensitive = true }
variable "azure_client_id"        { type = string, sensitive = true }
variable "azure_client_secret"    { type = string, sensitive = true }
variable "azure_location"         { type = string, default = "East Asia" }