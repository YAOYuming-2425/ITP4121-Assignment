output "eks_endpoint" { value = aws_eks_cluster.main.endpoint }
output "private_subnets" { value = [aws_subnet.private_1.id, aws_subnet.private_2.id] }