# VPC
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  tags = { Name = "multi-cloud-eks-vpc" }
}

# 私有子网 1
resource "aws_subnet" "private_1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "ap-east-1a"
  map_public_ip_on_launch = false
  tags = { Name = "private-subnet-1" }
}

# 私有子网 2
resource "aws_subnet" "private_2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "ap-east-1b"
  map_public_ip_on_launch = false
  tags = { Name = "private-subnet-2" }
}

# EKS 集群
resource "aws_eks_cluster" "main" {
  name     = "multi-cloud-eks"
  role_arn = aws_iam_role.eks_role.arn
  vpc_config {
    subnet_ids = [aws_subnet.private_1.id, aws_subnet.private_2.id]
  }
}

# IAM 角色（EKS 使用）
resource "aws_iam_role" "eks_role" {
  name = "eks-cluster-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = { Service = "eks.amazonaws.com" }
    }]
  })
}

# 集群自动扩缩容
resource "aws_eks_node_group" "main" {
  cluster_name    = aws_eks_cluster.main.name
  node_group_name = "worker-node"
  node_role_arn   = aws_iam_role.eks_node_role.arn
  subnet_ids      = [aws_subnet.private_1.id, aws_subnet.private_2.id]
  scaling_config {
    desired_size = 2
    min_size     = 1
    max_size     = 4  # 自动扩容上限
  }
}

# CloudWatch 日志
resource "aws_cloudwatch_log_group" "eks_logs" {
  name = "/aws/eks/multi-cloud/logs"
  retention_in_days = 7
}