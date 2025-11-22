# Local variable for cluster name - matches the cluster_name in EKS module
locals {
  cluster_name = "henry-secure"
  aws_region   = "us-east-1"
}

# Data source to get EKS cluster information for provider configuration
data "aws_eks_cluster" "cluster" {
  name = local.cluster_name
  depends_on = [module.eks_cluster]
}

data "aws_eks_cluster_auth" "cluster" {
  name = local.cluster_name
  depends_on = [module.eks_cluster]
}

# Configure Kubernetes Provider for EKS
provider "kubernetes" {
  host                   = data.aws_eks_cluster.cluster.endpoint
  cluster_ca_certificate = base64decode(data.aws_eks_cluster.cluster.certificate_authority[0].data)

  exec {
    api_version = "client.authentication.k8s.io/v1beta1"
    command     = "aws"
    args = [
      "eks",
      "get-token",
      "--cluster-name",
      local.cluster_name,
      "--region",
      local.aws_region
    ]
  }
}

# Configure Helm Provider for EKS
provider "helm" {
  kubernetes {
    host                   = data.aws_eks_cluster.cluster.endpoint
    cluster_ca_certificate = base64decode(data.aws_eks_cluster.cluster.certificate_authority[0].data)

    exec {
      api_version = "client.authentication.k8s.io/v1beta1"
      command     = "aws"
      args = [
        "eks",
        "get-token",
        "--cluster-name",
        local.cluster_name,
        "--region",
        local.aws_region
      ]
    }
  }
}

