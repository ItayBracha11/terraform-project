# Terraform AWS ALB Project

## Overview

This project provisions a basic production-style AWS setup using Terraform:

* VPC with public subnets across multiple Availability Zones
* EC2 instances running Nginx (via user data)
* Application Load Balancer (ALB) distributing traffic to the instances
* Remote Terraform state stored in S3 with DynamoDB state locking

The project is structured using **modules** to keep networking, compute, and security concerns separated.

---

## Requirements

Before running Terraform, ensure you have:

* Terraform >= 1.x installed
* An AWS account
* AWS CLI configured (`aws configure`)
* Permissions to manage:

  * EC2, VPC, ALB
  * S3
  * DynamoDB

---

## One-Time AWS Setup (Required)

Terraform **does not create its own backend**. You must create these manually:

### 1. S3 Bucket for Terraform State

* Globally unique name (e.g. `tf-state-prod-itay`)
* Region must match the backend configuration
* Versioning enabled (recommended)

### 2. DynamoDB Table for State Locking

* Table name must match the backend config (e.g. `terraform-locks`)
* Partition key:

  * **Name:** `LockID`
  * **Type:** String

These are required for safe, collaborative Terraform usage.

---

## Project Structure

```
.
├── main.tf              # Root module – wires everything together
├── variables.tf         # Root-level variables
├── outputs.tf           # Root-level outputs
├── backend.tf           # S3 + DynamoDB backend configuration
├── modules/
│   ├── network/         # VPC, subnets, routing
│   ├── security/        # Security groups
│   └── compute/         # EC2 instances, ALB, target groups
```

### Hierarchy Rules

* **Root module**: orchestrates modules and cross-module wiring
* **Child modules**: manage only their own resources
* Modules never reference each other directly — only via inputs/outputs

---

## How to Run

1. Clone the repository
2. Create the S3 bucket and DynamoDB table (see above)
3. Update backend configuration if needed
4. Initialize Terraform:

   ```bash
   terraform init
   ```
5. Review the plan:

   ```bash
   terraform plan
   ```
6. Apply the infrastructure:

   ```bash
   terraform apply
   ```

After apply completes, Terraform will output the ALB DNS name. Open it in a browser to verify Nginx is running.

---

## Notes

* EC2 instances do **not** require public IPs when accessed via ALB
* SSH access is optional and controlled via security groups
* Target group attachments are handled at the root level to avoid module coupling

---

## Cleanup

To destroy all resources:

```bash
terraform destroy
```
