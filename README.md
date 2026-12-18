# aws-3tier-project

Production-style 3-tier AWS architecture provisioned with Terraform on `ap-south-1`, featuring a multi-AZ VPC, NAT Gateway egress for private workloads, Application Load Balancer, Auto Scaling Group, RDS MySQL 8.0, IAM/SSM access, AWS Secrets Manager, CloudWatch alarms + SNS, and GitHub Actions validation.

## Architecture Overview

- **Network (`terraform/modules/network`)**: Multi-AZ VPC across `ap-south-1a` and `ap-south-1b` with public, private app, and private DB subnets, Internet Gateway, NAT Gateway, and route table associations.
- **Security (`terraform/modules/security`)**: Security group chaining (`alb-sg` -> `app-sg` -> `db-sg`), EC2 IAM instance profile with SSM core policy, and AWS Secrets Manager credentials backed by `random_password`.
- **Compute (`terraform/modules/compute`)**: ALB, target group (`/health`), launch template (Amazon Linux 2023 + Nginx), and Auto Scaling Group in private app subnets.
- **Database (`terraform/modules/database`)**: Private, encrypted RDS MySQL 8.0 instance in a DB subnet group.
- **Observability (`terraform/modules/observability`)**: CloudWatch CPU alarms for ASG and RDS wired to an SNS alert topic.

## CI/CD

- GitHub Actions workflow under `.github/workflows/` runs `terraform fmt -check` and `terraform validate` on pushes/PRs.

## Quick Run & Cleanup
