output "aws_eks_endpoint" { value = module.aws_eks.eks_endpoint }
output "azure_aks_endpoint" { value = module.azure_aks.aks_endpoint }
output "aws_private_subnets" { value = module.aws_eks.private_subnets }
output "azure_private_subnets" { value = module.azure_aks.private_subnets }