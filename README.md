# Terraform AWS Auto Scaling Platform ☁️🚀

Scalable web infrastructure deployed on AWS using Terraform with Application Load Balancer (ALB), Auto Scaling Group (ASG), Launch Templates, Target Groups, and CloudWatch scaling policies.

This project demonstrates automatic scale-out and scale-in of EC2 instances based on CPU utilization while distributing traffic through an Application Load Balancer.

---

## Architecture

User
↓
Application Load Balancer (ALB)
↓
Target Group
↓
Auto Scaling Group (ASG)
↓
Launch Template
↓
EC2 Instances (Amazon Linux 2 + Nginx)

---

## Features

* Infrastructure as Code using Terraform
* Application Load Balancer (Internet Facing)
* Auto Scaling Group
* Launch Template
* Dynamic scaling using CloudWatch
* Target Group health checks
* Automatic target registration
* Automatic target deregistration
* User-data based Nginx deployment
* Scale Out and Scale In validation

---

## Project Flow

Traffic arrives

↓

ALB receives requests

↓

Target Group routes traffic

↓

ASG launches EC2 instances

↓

Launch Template provisions server

↓

User-data installs and configures Nginx

↓

Health checks validate instances

↓

Traffic distributed across healthy instances

---

## Auto Scaling Validation

Test performed:

Initial Capacity:

1 Instance

Load Generated:

CPU stress

Observed Scaling:

1 → 2 → 3 → 4

After load removed:

4 → 3 → 2 → 1

Result:

Successful dynamic scale-out and scale-in.

---

## Project Structure

```text
terraform-aws-autoscaling-platform/
│
├── provider.tf
│   └── AWS provider configuration
│
├── security.tf
│   └── Security Groups for ALB and EC2
│
├── alb.tf
│   └── Application Load Balancer + Listener
│
├── target.tf
│   └── Target Group + Health Checks
│
├── launch-template.tf
│   └── Launch Template configuration
│
├── asg.tf
│   └── Auto Scaling Group
│
├── scaling.tf
│   └── Target Tracking Scaling Policy
│
├── data.tf
│   └── Data sources (VPC/Subnets)
│
├── var.tf
│   └── Variables
│
├── terraform.tfvars
│   └── Variable values
│
├── script.sh
│   └── User-data bootstrap script
│
├── userdata.sh
│   └── Additional user-data experiments
│
├── photos/
│   └── Architecture and testing screenshots
│
└── README.md
```

---

## User Data Responsibilities

The bootstrap script performs:

* Install Nginx
* Enable service
* Start service
* Fetch metadata
* Generate dynamic HTML page
* Display:

  * Hostname
  * Instance ID
  * Public IP
  * Private IP

---

## Health Check Configuration

Protocol:

HTTP

Path:

/

Matcher:

200

Target:

Healthy instances only

---

## Technologies Used

Terraform
AWS EC2
Application Load Balancer
Auto Scaling Group
Launch Templates
Target Groups
CloudWatch
Amazon Linux 2
Nginx

---

## Deployment

Initialize:

```bash
terraform init
```

Plan:

```bash
terraform plan
```

Deploy:

```bash
terraform apply
```

Destroy:

```bash
terraform destroy
```

---

## Learning Outcomes

* Infrastructure provisioning using Terraform
* Load balancing concepts
* Auto Scaling lifecycle
* Health check debugging
* User-data troubleshooting
* CloudWatch based scaling
* Production-style infrastructure testing

---

Built and tested by Yuvraj 🚀
