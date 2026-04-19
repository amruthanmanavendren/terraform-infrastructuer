Terraform AWS Infrastructure Project

This project provisions AWS infrastructure using Terraform.
It creates networking resources, an EC2 instance with automatic Nginx installation, and an S3 bucket with uploaded files.

Infrastructure Created

The following AWS resources are provisioned:

VPC
Public Subnet
Internet Gateway
Route Table
Route Table Association
Security Group
EC2 Instance
S3 Bucket
Upload files to S3 bucket from local system


Architecture

VPC
├── Public Subnet
│ └── EC2 Instance 
├── Internet Gateway
└── Route Table

Security Group
├── Allow SSH (22)
└── Allow HTTP (80)

S3 Bucket
└── Upload files from local directory

Project Structure
terraform-aws-infra
│
├── provider.tf
├── vpc.tf
├── terraform.tf
├── security-group.tf
├── ec2.tf
├── s3.tf
└── file1.txt


Prerequisites

Before running Terraform ensure the following are installed:

Terraform
AWS CLI
AWS Account
IAM user with programmatic access

Configure AWS credentials:

aws configure

Enter:

Access Key
Secret Key
Region: ap-south-1
Terraform Commands

Initialize Terraform:

terraform init

Preview infrastructure changes:

terraform plan

Create infrastructure:

terraform apply

Destroy infrastructure:

terraform destroy


Author

Amrutha N Manavendren
Backend Developer | Python | Django | DevOps Learning