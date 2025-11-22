# VPC Configuration
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_tags" {
  description = "Tags for the VPC"
  type        = map(string)
  default = {
    Name = "main-vpc-eks"
  }
}

# Subnet Configuration
variable "subnet_count" {
  description = "Number of public subnets to create"
  type        = number
  default     = 2
}

variable "subnet_tags" {
  description = "Additional tags for subnets (Name will be appended with index)"
  type        = map(string)
  default     = {}
}

# Internet Gateway Configuration
variable "igw_tags" {
  description = "Tags for the Internet Gateway"
  type        = map(string)
  default = {
    Name = "main-igw"
  }
}

# Route Table Configuration
variable "route_table_tags" {
  description = "Tags for the Route Table"
  type        = map(string)
  default = {
    Name = "main-route-table"
  }
}

# EKS Cluster Configuration
variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version to use for the EKS cluster"
  type        = string
  default     = "1.33"
}

variable "cluster_addons" {
  description = "Map of cluster addon configurations"
  type        = any
}

variable "cluster_endpoint_public_access" {
  description = "Indicates whether or not the Amazon EKS public API server endpoint is enabled"
  type        = bool
  default     = true
}

variable "enable_cluster_creator_admin_permissions" {
  description = "Grant the cluster creator cluster admin permissions"
  type        = bool
  default     = true
}

variable "authentication_mode" {
  description = "The authentication mode for the cluster. Valid values: API, API_AND_CONFIG_MAP, CONFIG_MAP"
  type        = string
  default     = "API_AND_CONFIG_MAP"
}

# EKS Managed Node Groups Configuration
variable "eks_managed_node_groups" {
  description = "Map of EKS managed node group definitions to create"
  type        = any
  default = {
    example = {
      instance_types      = ["t3.medium"]
      min_size            = 1
      max_size            = 2
      desired_size        = 1
      bootstrap_extra_args = "--kubelet-extra-args '--max-pods=110'"
    }
  }
}

# Common Tags
variable "tags" {
  description = "A map of tags to assign to the resource"
  type        = map(string)
  default = {
    Environment = "dev"
    Terraform   = "true"
    Testing     = "Pull-Request"
  }
}

