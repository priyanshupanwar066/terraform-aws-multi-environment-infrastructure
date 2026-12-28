# terraform-aws-multi-environment-infrastructure

# Terraform AWS Multi-Environment Infrastructure

A reusable Infrastructure as Code (IaC) project built using **Terraform and AWS** to provision and manage three separate environments: **Development, Staging, and Production**.

The project uses a reusable Terraform module to deploy AWS resources with environment-specific configurations, reducing code duplication and making infrastructure management easier.

## Architecture

The infrastructure consists of three environments:

| Environment | EC2 Instances | Instance Type | EBS Storage |
|---|---:|---|---:|
| Development | 1 | t3.micro | 10 GB |
| Staging | 1 | t3.small | 10 GB |
| Production | 2 | t3.small | 20 GB |

Each environment provisions the following AWS resources:

- EC2 Instances – Application compute resources.
- AWS Key Pair – SSH authentication.
- Security Groups – Network access control.
- Default VPC – AWS networking.
- S3 Bucket – Object storage.
- DynamoDB Table – NoSQL database.

## Technologies Used

- Terraform
- AWS EC2
- AWS S3
- AWS DynamoDB
- AWS VPC
- AWS Security Groups
- Terraform Modules
- Infrastructure as Code (IaC)

## Project Structure

```text
terraform-aws-multi-environment-infrastructure/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
│
├── infra-app/
│   ├── main.tf
│   ├── ec2.tf
│   ├── s3.tf
│   ├── dynamodb.tf
│   └── variables.tf
│
├── terra-key-ec2.pub
│
└── README.md
```

*Note: Adjust the file tree according to your actual repository structure.*

## Terraform Concepts Implemented

- **Modules:** Created reusable infrastructure modules for multiple environments.
- **Variables:** Used input variables for dynamic configurations.
- **Count:** Provisioned multiple EC2 instances.
- **Conditional Expressions:** Applied different EBS storage sizes based on the environment.
- **Resource Dependencies:** Managed dependencies using `depends_on`.
- **String Interpolation:** Generated environment-specific resource names.
- **Infrastructure as Code:** Managed AWS infrastructure through Terraform.

## Environment Configuration

The root module calls the same reusable module three times with different configurations.

### Development
- 1 EC2 instance
- t3.micro instance type
- 10 GB storage

### Staging
- 1 EC2 instance
- t3.small instance type
- 10 GB storage

### Production
- 2 EC2 instances
- t3.small instance type
- 20 GB storage

## Prerequisites

Before deploying this infrastructure, make sure you have:

1. An AWS account.
2. AWS CLI installed and configured.
3. Terraform installed.
4. Appropriate AWS IAM permissions.
5. An SSH public key file named `terra-key-ec2.pub`.

## Deployment Guide

### 1. Clone the repository

```bash
git clone https://github.com/priyanshupanwar066/terraform-aws-multi-environment-infrastructure.git
```

### 2. Navigate to the project

```bash
cd terraform-aws-multi-environment-infrastructure
```

### 3. Initialize Terraform

```bash
terraform init
```

### 4. Validate the configuration

```bash
terraform validate
```

### 5. Review the execution plan

```bash
terraform plan
```

### 6. Deploy the infrastructure

```bash
terraform apply
```

Type `yes` to confirm deployment.

### 7. Destroy the infrastructure

When the infrastructure is no longer needed:

```bash
terraform destroy
```

Review the destruction plan carefully before confirming.

## Learning Outcomes

Through this project, I gained practical experience in:

- Managing multiple AWS environments using Terraform.
- Building reusable Terraform modules.
- Provisioning AWS resources through IaC.
- Managing environment-specific infrastructure configurations.
- Understanding Terraform resource dependencies.
- Automating cloud infrastructure provisioning.

## Future Improvements

- Implement S3 Remote Backend for Terraform state management.
- Configure state locking using an appropriate locking mechanism.
- Create custom VPCs and public/private subnets.
- Improve IAM security and least-privilege access.
- Integrate Terraform with GitHub Actions CI/CD.
- Implement separate state management for each environment.

## Author

**Priyanshu Panwar**

GitHub: [@priyanshupanwar066](https://github.com/priyanshupanwar066)

LinkedIn: [Priyanshu Panwar](https://linkedin.com/in/priyanshu-panwar-cloud-devops/)

---

⭐ If you find this project useful, feel free to star the repository!
