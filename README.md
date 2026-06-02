# aws-infra-terraform-modules

Reusable, production-ready Terraform modules for core AWS services. Each module is independently versioned, documented, and includes usage examples.

## Modules

| Module | Description |
|--------|-------------|
| `modules/vpc` | VPC with public/private subnets across 3 AZs, NAT Gateway, VPC Flow Logs |
| `modules/eks` | EKS cluster with managed node groups, IRSA, and KMS encryption |
| `modules/rds` | RDS PostgreSQL with Multi-AZ, automated backups, parameter groups |
| `modules/iam` | IAM roles and policies following least-privilege principle |

## Usage Example — Full Stack

```hcl
module "vpc" {
  source = "./modules/vpc"

  project    = "ml-platform"
  environment = "production"
  cidr_block = "10.0.0.0/16"
  azs        = ["eu-west-1a", "eu-west-1b", "eu-west-1c"]
}

module "eks" {
  source = "./modules/eks"

  project            = "ml-platform"
  environment        = "production"
  vpc_id             = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids
  kubernetes_version = "1.30"
}
```

## Module Design Principles

- **No hardcoded values** — all configuration via variables with sensible defaults
- **Tagging strategy** — consistent `Project`, `Environment`, `ManagedBy`, `Owner` tags on every resource
- **Encryption everywhere** — KMS encryption on EBS, RDS, Secrets Manager by default
- **Least-privilege IAM** — scoped resource ARNs, no wildcard `*` actions in production policies
- **Backend** — designed for remote state in S3 with DynamoDB locking

## Requirements

```hcl
terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
```

## License

MIT
