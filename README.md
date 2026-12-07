# AWS Terraform S3 Static Website

This project uses **Terraform** to provision AWS infrastructure for hosting a static website on **Amazon S3**.

## Project Overview

The goal of this project is to practice Infrastructure as Code (IaC) by defining AWS resources in Terraform configuration files instead of creating them manually in the AWS Console.

> Update this section if your Terraform configuration uses a different hosting setup or includes additional AWS services.

## Technologies Used

- AWS
- Amazon S3
- Terraform
- AWS CLI

## Project Structure

```text
AWS_TERRAFORM_S3_STATIC/
├── .terraform/                 # Terraform working directory (do not commit)
├── .terraform.lock.hcl         # Provider dependency lock file (commit this)
├── error.html                  # Custom error page
├── image.png                   # Website profile image
├── index.html                  # Website home page
├── main.tf                     # Main Terraform resource configuration
├── output.tf                   # Terraform output values
├── provider.tf                 # AWS provider configuration
├── variable.tf                 # Input variable declarations
├── README.md                   # Project documentation
├── .gitignore                  # Files excluded from Git
└── terraform.tfstate            # Local Terraform state (do not commit)
```

## Prerequisites

Before running this project, make sure you have:

1. An AWS account.
2. Terraform installed.
3. AWS CLI installed and configured.
4. An AWS identity with permissions required by the resources defined in your Terraform files.

Configure AWS credentials locally using:

```bash
aws configure
```

Use your own AWS credentials. Never add access keys or secret keys to this repository.

## How to Deploy

Run these commands from the project directory:

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Validate the configuration

```bash
terraform validate
```

### 3. Review the execution plan

```bash
terraform plan
```

### 4. Create the AWS resources

```bash
terraform apply
```

Review the plan and type `yes` only if you are sure you want to create the resources.

### 5. View Terraform outputs

```bash
terraform output
```

If your configuration provides a website endpoint as an output, open that URL in your browser.

## Update the Website

Edit `index.html`, `error.html`, or `image.png` as needed. If your Terraform configuration uploads these files to S3 through Terraform resources, run:

```bash
terraform plan
terraform apply
```

## Clean Up AWS Resources

When you no longer need the infrastructure, run:

```bash
terraform destroy
```

Review the resources Terraform plans to delete before confirming. This can permanently remove resources and hosted website content.

## Important: Files Not to Push to Git

Do **not** commit Terraform state files or the `.terraform` working directory. State files can contain sensitive infrastructure information.

A suitable `.gitignore` is:

```gitignore
# Terraform working files
.terraform/

# Terraform state files
*.tfstate
*.tfstate.*
*.tfstate.backup

# Sensitive variable files
*.tfvars
*.tfvars.json

# Crash logs
crash.log
crash.*.log

# Local override files
override.tf
override.tf.json
*_override.tf
*_override.tf.json

# OS/editor files
.DS_Store
.vscode/
```

Keep `.terraform.lock.hcl` in Git so the project uses consistent provider dependency selections.

## Author

**Harsha Manugunta**

- GitHub: https://github.com/harsha-manugunta
- Project repository: https://github.com/harsha-manugunta/aws_terraform_static_s3

---

Built as a hands-on project to learn AWS and Terraform.
