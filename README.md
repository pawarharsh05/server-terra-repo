# AWS VPC and EC2 Infrastructure with Terraform

A Terraform learning project that separates network and compute resources into reusable modules.

## Architecture

The root configuration composes two local modules:

- **VPC module:** creates one VPC, two public subnets, one private subnet, an Internet Gateway, a NAT Gateway, route tables, and subnet associations.
- **EC2 module:** creates two public instances and one private instance with security groups. The public RDP ingress rules are restricted to the configured administrator CIDR.

The default AWS region is `ap-south-1`. Review all CIDR ranges, AMI values, instance types, security rules, and estimated costs before planning or applying.

## Repository structure

```text
.
├── main.tf
├── versions.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── .gitignore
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

## Configure access safely

The root module requires `admin_cidr` for RDP access to the public jump hosts. Copy the example file and replace the documentation-only TEST-NET address with your trusted public IPv4 address in CIDR notation, normally `your.ip.address/32`.

```bash
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars and set admin_cidr to your trusted public IP /32.
```

Do not use `0.0.0.0/0` for administrative RDP or SSH access.

## Initialize and review

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Review the plan and confirm the target AWS account, region, and expected resource costs before provisioning:

```bash
terraform apply
```

## Security and cost considerations

- The EC2 module currently generates an SSH key pair with the Terraform TLS provider. The generated private key material is stored in Terraform state. Treat state as sensitive: use encrypted remote state with strict access controls, and never commit state files or share them.
- Keep the administrator CIDR narrow and current. Do not expose RDP or SSH to the public internet.
- NAT Gateways, Elastic IPs, and EC2 instances can incur ongoing AWS charges.

When the environment is no longer required, review the target workspace and use `terraform destroy` to remove Terraform-managed resources.
