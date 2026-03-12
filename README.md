# AWS DevOPS Capstone Project

An event-driven serverless file processing pipeline on AWS, provisioned entirely with Terraform. When a file is uploaded to an S3 bucket, an event notification triggers a Lambda function that logs the file metadata to CloudWatch.

## Architecture

```
File Upload --> S3 Bucket --> S3 Event Notification --> Lambda Function --> CloudWatch Logs
                (versioned)   (ObjectCreated:*)          (Python 3.9)       (file metadata)
```

A VPC with a public subnet and internet gateway is also provisioned as a networking foundation.

## AWS Resources

| Category   | Resources                                                  |
| ---------- | ---------------------------------------------------------- |
| Networking | VPC, Public Subnet, Internet Gateway, Route Table          |
| Storage    | S3 Bucket (versioned), Bucket Notification                 |
| Compute    | Lambda Function (Python 3.9), Lambda Permission            |
| Security   | IAM Role, Basic Execution Policy, S3 Read Inline Policy    |

**Total: 13 resources**

## Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.0
- AWS CLI configured with valid credentials
- Python 3.9+ (for Lambda code development)

## Project Structure

```
.
├── main.tf                  # Provider and Terraform configuration
├── variables.tf             # Input variable definitions
├── outputs.tf               # Output value definitions
├── vpc.tf                   # VPC, subnet, IGW, route table
├── s3.tf                    # S3 bucket, versioning, event notification
├── lambda.tf                # Lambda function and S3 invoke permission
├── iam.tf                   # IAM role and policies for Lambda
├── lambda-code/
│   └── lambda_function.py   # Lambda source code (Python)
├── lambda.zip               # Packaged Lambda deployment artifact
├── .gitignore               # Git ignore rules
└── .terraform.lock.hcl      # Provider dependency lock file
```

## Configuration

All variables have sensible defaults and can be overridden in a `terraform.tfvars` file or via `-var` flags.

| Variable               | Default                            | Description              |
| ---------------------- | ---------------------------------- | ------------------------ |
| `aws_region`           | `ap-south-1`                       | AWS deployment region    |
| `vpc_cidr`             | `10.0.0.0/16`                      | VPC CIDR block           |
| `subnet_cidr`          | `10.0.1.0/24`                      | Public subnet CIDR       |
| `availability_zone`    | `ap-south-1a`                      | Subnet availability zone |
| `s3_bucket_name`       | `student-file-upload-bucket-demo`  | S3 bucket name           |
| `lambda_function_name` | `file_processor`                   | Lambda function name     |
| `lambda_runtime`       | `python3.9`                        | Lambda runtime           |
| `environment`          | `development`                      | Environment tag          |

## Usage

Initialize the Terraform working directory:

```bash
terraform init
```

Preview the infrastructure changes:

```bash
terraform plan
```

Apply the configuration to provision resources:

```bash
terraform apply
```

## Outputs

After a successful apply, the following values are exported:

| Output                  | Description                        |
| ----------------------- | ---------------------------------- |
| `vpc_id`                | ID of the created VPC              |
| `subnet_id`             | ID of the public subnet            |
| `s3_bucket_name`        | Name of the S3 bucket              |
| `s3_bucket_arn`         | ARN of the S3 bucket               |
| `lambda_function_arn`   | ARN of the Lambda function         |
| `lambda_function_name`  | Name of the Lambda function        |
| `lambda_role_arn`       | ARN of the Lambda execution role   |
| `internet_gateway_id`   | ID of the internet gateway         |

## Cleanup

To destroy all provisioned resources:

```bash
terraform destroy
```
