##############################################################################
# Module: eks — Input Variables
##############################################################################

variable "cluster_name" {
  description = "Name of the EKS cluster. Also used as a prefix for related resources."
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version for the EKS cluster (e.g. '1.29')."
  type        = string
  default     = "1.29"
}

variable "vpc_id" {
  description = "ID of the VPC where the cluster will be deployed."
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for the cluster and node groups. Should be private subnets."
  type        = list(string)
}

variable "endpoint_public_access" {
  description = "Whether the EKS cluster API endpoint is publicly accessible."
  type        = bool
  default     = false
}

variable "public_access_cidrs" {
  description = "CIDR blocks allowed to access the public API endpoint. Only used when endpoint_public_access = true."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "enable_irsa" {
  description = "Enable IAM Roles for Service Accounts (IRSA) via an OIDC provider."
  type        = bool
  default     = true
}

variable "node_groups" {
  description = <<-EOT
    Map of node group configurations. Each key is the node group name.
    Required per group: instance_types, min_size, max_size, desired_size.
    Optional per group: disk_size, ami_type, ami_id, labels, taints.

    Example:
    {
      cpu = {
        instance_types = ["t3.xlarge"]
        min_size       = 2
        max_size       = 10
        desired_size   = 3
      }
      gpu = {
        instance_types = ["g4dn.xlarge"]
        min_size       = 1
        max_size       = 8
        desired_size   = 2
        disk_size      = 200
        ami_id         = "ami-0abc123"
        taints = [{
          key    = "nvidia.com/gpu"
          value  = "true"
          effect = "NO_SCHEDULE"
        }]
      }
    }
  EOT
  type        = any
  default     = {}
}

variable "tags" {
  description = "Map of tags to apply to all resources created by this module."
  type        = map(string)
  default     = {}
}
