\# TravelMemory Deployment using Terraform \& Ansible



!\[Terraform](https://img.shields.io/badge/Terraform-IaC-623CE4?style=for-the-badge\\\&logo=terraform)

!\[Ansible](https://img.shields.io/badge/Ansible-Automation-EE0000?style=for-the-badge\\\&logo=ansible)

!\[AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?style=for-the-badge\\\&logo=amazonaws)

!\[MongoDB](https://img.shields.io/badge/MongoDB-Database-47A248?style=for-the-badge\\\&logo=mongodb)

!\[NodeJS](https://img.shields.io/badge/Node.js-Backend-339933?style=for-the-badge\\\&logo=node.js)

!\[React](https://img.shields.io/badge/React-Frontend-61DAFB?style=for-the-badge\\\&logo=react)

!\[PM2](https://img.shields.io/badge/PM2-Process\_Manager-2B037A?style=for-the-badge)



\---



\# Project Overview



TravelMemory is a full-stack MERN (MongoDB, Express.js, React.js, Node.js) application that enables users to store and manage travel experiences.



This project demonstrates complete infrastructure automation using \*\*Terraform\*\* and \*\*Ansible\*\* on \*\*Amazon Web Services (AWS)\*\*.



The deployment provisions AWS infrastructure, configures the operating systems automatically, installs all required software packages, deploys the MERN application, and manages the backend service using PM2.



\---



\# Architecture Diagram



```

&#x20;                    Internet

&#x20;                        |

&#x20;                 Public IP Address

&#x20;                        |

&#x20;               -------------------

&#x20;               |                 |

&#x20;         React Frontend      Node.js Backend

&#x20;            Port 3000          Port 3001

&#x20;               |                 |

&#x20;               |-----------------|

&#x20;                       |

&#x20;                 MongoDB Database

&#x20;                    Port 27017

&#x20;                       |

&#x20;                 Private DB Server

```



\### Components



\* AWS EC2 Web Server (Ubuntu)

\* AWS EC2 Database Server (Ubuntu)

\* MongoDB

\* Node.js Backend

\* React Frontend

\* PM2 Process Manager

\* Terraform Infrastructure

\* Ansible Configuration Management



\---



\# Technologies Used



| Category                 | Technology   |

| ------------------------ | ------------ |

| Cloud Platform           | AWS EC2      |

| Infrastructure as Code   | Terraform    |

| Configuration Management | Ansible      |

| Operating System         | Ubuntu 22.04 |

| Backend                  | Node.js      |

| Frontend                 | React.js     |

| Database                 | MongoDB      |

| Process Manager          | PM2          |

| Version Control          | Git          |

| Repository               | GitHub       |



\---



\# Project Structure



```

TravelMemory-Terraform-Ansible

│

├── terraform/

│   ├── versions.tf

│   ├── provider.tf

│   ├── variables.tf

│   ├── networking.tf

│   ├── security.tf

│   ├── iam.tf

│   ├── ec2.tf

│   ├── outputs.tf

│   └── terraform.tfvars.example

│

├── ansible/

│   ├── inventory

│   ├── db.yml

│   ├── web.yml

│   └── deploy.yml

│

├── screenshots/

│   ├── terraform-validate.png

│   ├── terraform-plan.png

│   ├── terraform-output.png

│   ├── ansible-db.png

│   ├── ansible-web.png

│   ├── ansible-deploy.png

│   ├── pm2.png

│   ├── home-page.png

│   ├── add-experience.png

│   └── trip-details.png

│

├── README.md

└── .gitignore

```



\---



\# Infrastructure Provisioning (Terraform)



Terraform was used to automate the complete AWS infrastructure deployment.



\## Resources Created



\* VPC

\* Public Subnet

\* Internet Gateway

\* Route Table

\* Security Groups

\* IAM Role

\* IAM Instance Profile

\* EC2 Web Server

\* EC2 Database Server



\## Terraform Commands



```bash

terraform init



terraform validate



terraform plan



terraform apply

```



\---



\# Configuration Management (Ansible)



Ansible automated the complete software installation and deployment process.



\## Database Server



\* MongoDB Installation

\* MongoDB Configuration

\* Enable Authentication

\* Start MongoDB Service



Playbook:



```

db.yml

```



\---



\## Web Server



\* Install Node.js

\* Install Git

\* Install PM2

\* Clone Repository

\* Install Dependencies



Playbook:



```

web.yml

```



\---



\## Application Deployment



\* Configure Environment Variables

\* Install Backend Packages

\* Install Frontend Packages

\* Start Backend with PM2

\* Build React Application

\* Start React Application



Playbook:



```

deploy.yml

```



\---



\# Deployment Steps



\## Clone Repository



```bash

git clone <repository-url>

```



\---



\## Terraform



```bash

cd terraform



terraform init



terraform validate



terraform plan



terraform apply

```



\---



\## Configure Inventory



Update:



```

ansible/inventory

```



with the public IP of the Web Server and Database Server.



\---



\## Run Ansible Playbooks



```bash

ansible-playbook -i inventory db.yml



ansible-playbook -i inventory web.yml



ansible-playbook -i inventory deploy.yml

```



\---



\## Verify PM2



```bash

pm2 list

```



\---



\## Access Application



Frontend



```

http://<WEB\_PUBLIC\_IP>:3000

```



Backend



```

http://<WEB\_PUBLIC\_IP>:3001/trip

```



\---



\# Screenshots



\## Terraform



\* terraform-validate.png

\* terraform-plan.png

\* terraform-output.png



\---



\## Ansible



\* ansible-db.png

\* ansible-web.png

\* ansible-deploy.png



\---



\## PM2



\* pm2.png



\---



\## Application



\* home-page.png

\* add-experience.png

\* trip-details.png



\---



\# Project Features



\* Infrastructure as Code using Terraform

\* Automated Server Configuration using Ansible

\* MERN Stack Application Deployment

\* MongoDB Database Server

\* PM2 Process Management

\* Secure Security Groups

\* Environment Variable Configuration

\* Fully Automated Deployment Process



\---



\# Future Enhancements



\* Application Load Balancer (ALB)

\* Auto Scaling Group (ASG)

\* HTTPS using ACM

\* Route53 Domain Integration

\* Docker Containerization

\* Kubernetes (Amazon EKS)

\* CI/CD Pipeline using Jenkins or GitHub Actions

\* Monitoring with CloudWatch

\* Terraform Remote Backend using S3

\* Terraform State Locking using DynamoDB



\---



\# Learning Outcomes



Through this project, I gained hands-on experience with:



\* AWS Infrastructure Provisioning

\* Terraform

\* Ansible Automation

\* Linux Server Administration

\* MongoDB Installation

\* Node.js Deployment

\* React Deployment

\* PM2 Process Management

\* Git \& GitHub

\* Infrastructure Automation Best Practices



\---



\# Author



\*\*Rahul Bansal\*\*



Technical Consultant | VMware | AWS | Terraform | Ansible | DevOps | MERN Stack



GitHub:



https://github.com/Rahul-tech007



\---



\# License



This project is created for learning and educational purposes as part of the Hero Vired DevOps Program.



