module "eks_cluster" {
  source = "./modules/eks"

  vpc_cidr = "10.0.0.0/16"
  vpc_tags = {
    Name = "main-vpc-eks"
  }

  subnet_count = 2
  subnet_tags  = {}

  igw_tags = {
    Name = "main-igw"
  }

  route_table_tags = {
    Name = "main-route-table"
  }

  # EKS Cluster Configuration
  cluster_name    = "henry-secure"
  cluster_version = "1.34"

  cluster_addons = {
    coredns    = {}
    kube-proxy = {}
    vpc-cni = {
      before_compute = true
      most_recent    = true
      configuration_values = jsonencode({
        env = {
          ENABLE_PREFIX_DELEGATION = "true"
          WARM_PREFIX_TARGET       = "1"
        }
      })
    }
  }

  cluster_endpoint_public_access          = true
  enable_cluster_creator_admin_permissions = true
  authentication_mode                     = "API_AND_CONFIG_MAP"

  # Node Groups Configuration
  eks_managed_node_groups = {
    example = {
      instance_types       = ["t3.medium"]
      min_size             = 1
      max_size             = 2
      desired_size         = 1
      bootstrap_extra_args = "--kubelet-extra-args '--max-pods=110'"
    }
  }

  tags = {
    Environment = "lab"
    Terraform   = "true"
  }
}

# ArgoCD Module Configuration
module "argocd" {
  source = "./modules/argocd"

  cluster_name                   = module.eks_cluster.cluster_name
  cluster_endpoint               = module.eks_cluster.cluster_endpoint
  cluster_certificate_authority_data = module.eks_cluster.cluster_certificate_authority_data
  cluster_security_group_id      = module.eks_cluster.cluster_security_group_id

  # AWS Configuration
  aws_region = "us-east-1"

  # ArgoCD Helm Chart Configuration
  argocd_namespace = "argocd"
  argocd_chart_version = "9.1.3"
  argocd_release_name = "argocd"

  argocd_values = null

  tags = {
    Environment = "lab"
    Terraform   = "true"
  }

  depends_on = [
    module.eks_cluster
  ]
}

