# AWS VPC and EC2 Infrastructure with Terraform

A Terraform learning project that separates network and compute resources into reusable modules.

## Architecture

The root configuration in `main.tf` composes two modules:

- **VPC module:** creates a VPC, two public subnets, one private subnet, an Internet Gateway, a NAT Gateway, and route-table associations.
- **EC2 module:** creates instances in the public and private subnets with security groups.

The default AWS region in `variables.tf` is `ap-south-1`. Review all CIDR ranges, AMI values, instance types, access rules, and costs before applying.

## Repository structure

```text
.
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
└── modules/
    └── vpc/
        ├── main.tf
        ├── variables.tf
        ├── outputs.tf
        └── ec2/
            ├── main.tf
            ├── variables.tf
            └── outputs.tf
```

## Prerequisites

- Terraform CLI
- AWS CLI
- AWS credentials configured through a supported credential provider

## Initialize and review

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Apply only after reviewing the plan and confirming the target AWS account:

```bash
terraform apply
```

## Security and cost considerations

- Restrict administrative ingress to a trusted CIDR; do not expose RDP or SSH to `0.0.0.0/0`.
- Terraform state can contain generated private-key material and infrastructure details. Keep it encrypted and access-controlled; never commit state files.
- NAT Gateways, Elastic IPs, and EC2 instances can incur ongoing AWS charges.

When the environment is no longer required, review the target workspace and use `terraform destroy` to remove Terraform-managed resources.
