# TERRAFORM_03_STATE_S3_BACKEND

## Project Overview

This Terraform project demonstrates how to store Terraform state remotely using an AWS S3 backend. Remote state is useful for team collaboration, safer state management, and CI/CD workflows.

## What This Project Demonstrates

- Terraform remote backend configuration
- Storing `terraform.tfstate` in S3
- Centralized state management
- Better workflow for Jenkins or team-based deployments

## Technologies Used

| Technology | Purpose |
| --- | --- |
| Terraform | Infrastructure as Code |
| AWS S3 | Remote state storage |
| AWS Backend | Terraform state backend |

## Recommended Files

```text
TERRAFORM_03_STATE_S3_BACKEND/
├── backend.tf
├── provider.tf
├── main.tf
├── variables.tf
├── outputs.tf
└── README.md
```

## Backend Example

```hcl
terraform {
  backend "s3" {
    bucket = "your-terraform-state-bucket"
    key    = "terraform/state.tfstate"
    region = "ap-south-1"
  }
}
```

## Prerequisites

- AWS account
- Terraform installed
- AWS CLI configured
- Existing S3 bucket for Terraform state

## Create S3 Bucket Before Backend Setup

Create the backend bucket before running `terraform init`.

Example:

```bash
aws s3 mb s3://your-terraform-state-bucket --region ap-south-1
```

## Terraform Commands

### Initialize Backend

```bash
terraform init
```

Terraform will configure the S3 backend during initialization.

### Validate Configuration

```bash
terraform validate
```

### Plan Changes

```bash
terraform plan
```

### Apply Changes

```bash
terraform apply
```

## Destroy Resources

```bash
terraform destroy
```

## Important Notes

- Do not delete the S3 backend bucket while projects are using it.
- Do not manually edit Terraform state files.
- Keep backend bucket names globally unique.
- Enable bucket versioning for safer state recovery.
- Do not commit `.terraform/` or local state files to GitHub.

