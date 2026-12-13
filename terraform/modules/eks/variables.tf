variable "project" {
  type        = string
  description = "Project name"
  default     = "petclinic"
}
variable "environment" {
  type        = string
  description = "Environment"
  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "Environment must be 'dev' or 'prod'."
  }
}
variable "cluster_version" {
  type        = string
  description = "Kubernetes version"
  default     = "1.35"
  validation {
    condition     = can(regex("^1\\.(3[5-9]|[4-9][0-9])$", var.cluster_version))
    error_message = "Cluster version must be 1.35 or higher."
  }
}
variable "subnet_ids" {
  type        = list(string)
  description = "Subnet IDs for cluster"
}
variable "cluster_sg_id" {
  type        = string
  description = "Cluster security group ID"
}
variable "node_sg_id" {
  type        = string
  description = "Node security group ID"
}
variable "node_instance_types" {
  type        = list(string)
  description = "Instance types for nodes"
  default     = ["t4g.small"]
}
variable "node_ami_type" {
  type        = string
  description = "AMI type for nodes"
  default     = "AL2023_ARM_64_STANDARD"
  validation {
    condition     = contains(["AL2023_ARM_64_STANDARD", "AL2023_x86_64_STANDARD"], var.node_ami_type)
    error_message = "node_ami_type must be AL2023_ARM_64_STANDARD or AL2023_x86_64_STANDARD."
  }
}
variable "node_max_pods" {
  type        = number
  description = "Maximum number of Pods per EKS worker node (uses VPC CNI prefix delegation on t4g.small)"
  default     = 20
  validation {
    condition     = var.node_max_pods >= 11 && var.node_max_pods <= 110
    error_message = "node_max_pods must be between 11 and 110 for instances with fewer than 30 vCPUs."
  }
}
variable "node_min_size" {
  type        = number
  description = "Min node count"
  default     = 2
  validation {
    condition     = var.node_min_size >= 0
    error_message = "Min size must be non-negative."
  }
}
variable "node_max_size" {
  type        = number
  description = "Max node count"
  default     = 4
  validation {
    condition     = var.node_max_size >= 1
    error_message = "Max size must be at least 1."
  }
}
variable "node_desired_size" {
  type        = number
  description = "Desired node count"
  default     = 2
}
variable "node_disk_size" {
  type        = number
  description = "Disk size in GB"
  default     = 20
  validation {
    condition     = var.node_disk_size >= 20
    error_message = "Disk size must be at least 20 GB."
  }
}
variable "tags" {
  type        = map(string)
  description = "Additional tags"
  default     = {}
}
