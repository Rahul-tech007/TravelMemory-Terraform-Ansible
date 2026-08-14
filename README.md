# TravelMemory Deployment using Terraform & Ansible

![Terraform](https://img.shields.io/badge/Terraform-IaC-623CE4?style=for-the-badge&logo=terraform)
![Ansible](https://img.shields.io/badge/Ansible-Automation-EE0000?style=for-the-badge&logo=ansible)
![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?style=for-the-badge&logo=amazonaws)
![MongoDB](https://img.shields.io/badge/MongoDB-Database-47A248?style=for-the-badge&logo=mongodb)
![NodeJS](https://img.shields.io/badge/Node.js-Backend-339933?style=for-the-badge&logo=node.js)
![React](https://img.shields.io/badge/React-Frontend-61DAFB?style=for-the-badge)
![PM2](https://img.shields.io/badge/PM2-Process_Manager-2B037A?style=for-the-badge)

## Project Overview

TravelMemory is a full-stack MERN (MongoDB, Express.js, React.js,
Node.js) application for storing and managing travel experiences.

This project demonstrates AWS infrastructure provisioning with
**Terraform** and server configuration/application deployment with
**Ansible**.

The solution provisions a VPC with public and private subnets, separate
EC2 instances for the web and database tiers, MongoDB, Node.js, React,
and PM2.

## Architecture

``` text
                              Internet
                                  |
                         Public Web Server
                         Ubuntu EC2 / Public IP
                                  |
                    +-------------+-------------+
                    |                           |
              React Frontend               Node.js Backend
                 Port 3000                     Port 3001
                                                |
                                         Private Network
                                                |
                                         MongoDB Database
                                            Port 27017
                                                |
                                      Private DB EC2 Server
```

### AWS Network

``` text
VPC: 10.0.0.0/16
|
+-- Public Subnet: 10.0.1.0/24
|     |
|     +-- Web EC2
|     +-- Internet Gateway
|     +-- NAT Gateway + Elastic IP
|
+-- Private Subnet: 10.0.2.0/24
      |
      +-- Database EC2 / MongoDB
      +-- Outbound route through NAT Gateway
```

## Technologies Used

  Category                   Technology
  -------------------------- ----------------------
  Cloud                      AWS EC2
  IaC                        Terraform
  Configuration Management   Ansible
  OS                         Ubuntu
  Backend                    Node.js / Express.js
  Frontend                   React.js
  Database                   MongoDB
  Process Manager            PM2
  Version Control            Git / GitHub

## Project Structure

``` text
TravelMemory-Terraform-Ansible/
|
+-- terraform/
|   +-- versions.tf
|   +-- provider.tf
|   +-- variables.tf
|   +-- networking.tf
|   +-- security.tf
|   +-- iam.tf
|   +-- ec2.tf
|   +-- outputs.tf
|   +-- terraform.tfvars.example
|
+-- ansible/
|   +-- inventory
|   +-- db.yml
|   +-- web.yml
|   +-- deploy.yml
|   +-- inventory.current          # local only
|
+-- screenshots/
+-- README.md
+-- .gitignore
```

## Terraform Infrastructure

Terraform provisions:

-   VPC
-   Public subnet
-   Private subnet
-   Internet Gateway
-   NAT Gateway
-   Elastic IP
-   Public and private route tables
-   Route table associations
-   Web and database security groups
-   IAM role and instance profile
-   Web EC2 instance
-   Database EC2 instance

### Key Configuration

-   AWS Region: `ap-south-1`
-   Availability Zone: `ap-south-1b`
-   VPC: `10.0.0.0/16`
-   Public subnet: `10.0.1.0/24`
-   Private subnet: `10.0.2.0/24`
-   EC2 type: `t2.micro`

The deployment uses `ap-south-1b` because `t2.micro` capacity was
unavailable in `ap-south-1a` during deployment.

### Terraform Commands

``` bash
cd terraform

terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Inspect resources:

``` bash
terraform state list
terraform output
```

Destroy the environment when finished:

``` bash
terraform destroy
```

## SSH Security

SSH access is restricted using an administrator CIDR instead of
`0.0.0.0/0`.

`variables.tf`:

``` hcl
variable "admin_cidr" {
  description = "CIDR allowed to access SSH"
  type        = string
}
```

`security.tf`:

``` hcl
cidr_blocks = [var.admin_cidr]
```

The actual value belongs in the ignored `terraform/terraform.tfvars`,
for example:

``` hcl
admin_cidr = "YOUR_PUBLIC_IP/32"
```

## Ansible Configuration

### Database Server

`db.yml` automates:

-   Package updates
-   MongoDB repository configuration
-   MongoDB installation
-   MongoDB network binding
-   MongoDB service startup
-   MongoDB service verification

Run:

``` bash
ansible-playbook -i inventory db.yml
```

### Web Server

`web.yml` automates:

-   Git installation
-   Curl and build tools
-   Node.js installation
-   PM2 installation
-   TravelMemory repository checkout
-   Backend dependencies
-   Frontend dependencies

Run:

``` bash
ansible-playbook -i inventory web.yml
```

### Application Deployment

`deploy.yml` automates:

-   Backend `.env`
-   Frontend `.env`
-   Dependency installation
-   Backend startup with PM2
-   React production build
-   Frontend startup with PM2

Run:

``` bash
ansible-playbook -i inventory deploy.yml
```

## Inventory

The committed `ansible/inventory` is a sanitized template.

Replace:

``` text
WEB_SERVER_PUBLIC_IP
DB_SERVER_PRIVATE_IP
/path/to/travelmemory-key.pem
```

with values for the environment being deployed.

The actual working inventory is kept locally as:

``` text
ansible/inventory.current
```

and is excluded from Git.

## Application Ports

  Component            Port
  ----------------- -------
  React Frontend       3000
  Node.js Backend      3001
  MongoDB             27017

## Verification

### PM2

``` bash
ansible web -i inventory -m shell -a "pm2 status"
```

Expected processes:

``` text
travelmemory-backend
travelmemory-frontend
```

### Application Ports

``` bash
ansible web -i inventory -m shell -a "ss -lntp | grep -E ':3000|:3001'"
```

### Backend API

``` bash
curl http://<WEB_PUBLIC_IP>:3001/trip
```

### MongoDB

``` bash
mongosh --quiet --eval 'db.getSiblingDB("travelmemory").getCollectionNames()'
```

Verify trip records:

``` bash
mongosh --quiet --eval 'db.getSiblingDB("travelmemory").tripdetails.countDocuments()'
```

## Application Access

Frontend:

``` text
http://<WEB_PUBLIC_IP>:3000
```

Backend API:

``` text
http://<WEB_PUBLIC_IP>:3001/trip
```

## Evidence

### Terraform

-   `terraform-init.png`
-   `terraform-validate.png`
-   `terraform-state.png`
-   `terraform-output.png`

### AWS

-   `aws-vpc.png`
-   `aws-subnets.png`
-   `aws-route-tables.png`
-   `aws-nat-gateway.png`
-   `aws-security-groups.png`
-   `aws-ec2-instances.png`

### Ansible

-   `ansible-db.png`
-   `ansible-web.png`
-   `ansible-deploy.png`

### Application

-   `mongodb-data-count.png`
-   `backend-api.png`
-   `application-ports.png`
-   `pm2-status.png`
-   `home-page.png`
-   `add-experience.png`
-   `Travel Options.png`
-   `Trip Details.png`

## Project Features

-   Infrastructure as Code using Terraform
-   AWS public/private network architecture
-   NAT Gateway for private subnet outbound connectivity
-   Restricted SSH access using `/32` administrator CIDR
-   Automated server configuration with Ansible
-   MongoDB deployment
-   MERN application deployment
-   PM2 process management
-   Environment variable configuration
-   Infrastructure and application verification evidence

## Repository Hygiene

The following are intentionally excluded from Git:

``` text
terraform/.terraform/
terraform/*.tfstate
terraform/*.tfstate.*
terraform/terraform.tfvars
*.pem
*.ppk
ansible/inventory.current
terraform/plan.txt
```

Do not commit private SSH keys, Terraform state, or environment-specific
credentials.

## Future Enhancements

-   Application Load Balancer
-   Auto Scaling Group
-   HTTPS with ACM
-   Route 53
-   Docker containerization
-   Amazon EKS
-   CI/CD with Jenkins or GitHub Actions
-   CloudWatch monitoring
-   Terraform remote state using S3
-   State locking

## Learning Outcomes

-   AWS infrastructure provisioning
-   Terraform
-   Ansible automation
-   Linux administration
-   MongoDB deployment
-   Node.js deployment
-   React deployment
-   PM2 process management
-   Git and GitHub
-   Infrastructure automation and security practices

## Author

**Rahul Bansal**

Technical Consultant \| VMware \| AWS \| Terraform \| Ansible \| DevOps
\| MERN Stack

GitHub: https://github.com/Rahul-tech007

## License

This project is created for learning and educational purposes as part of
the Hero Vired DevOps Program.
