# 🚀 EpicBook Deployment on AWS using Terraform & Ansible

This project demonstrates end-to-end deployment of a **Node.js web application (EpicBook)** on **AWS EC2**, fully automated using **Terraform** for infrastructure provisioning and **Ansible** for configuration management.

---

## 🧩 Project Overview

We automated the setup of a production-ready environment for a sample Node.js app — **EpicBook**, a mini online bookstore — using modern DevOps tools.

**Tools & Technologies Used**
- **AWS EC2** – virtual servers in the cloud  
- **Terraform** – infrastructure as code (IaC) for provisioning resources  
- **Ansible** – configuration management and application deployment  
- **Amazon Linux 2023** – base OS image  
- **MariaDB 10.5** – relational database  
- **Node.js 20 (via NVM)** – runtime for the EpicBook app  

---

## 🏗️ Architecture Overview

1. **Terraform** provisions:
   - EC2 instance (Amazon Linux 2023)
   - Security group allowing SSH (22) and HTTP (3000)
   - Key pair for SSH access

2. **Ansible** configures:
   - Python 3.9 and dependencies
   - Installs NVM and Node.js 20
   - Installs and configures MariaDB
   - Clones the EpicBook app from GitHub
   - Seeds the database
   - Sets up a systemd service to keep the app running automatically

---

## ⚙️ Prerequisites

Before you start, ensure you have:
- AWS account and IAM credentials configured (`aws configure`)
- Terraform >= 1.6 installed  
- Ansible >= 2.16 installed  
- SSH key (used by Terraform to access the EC2 instance)

---

## 🚀 Step-by-Step Setup

### 1️⃣ Clone this repository
```bash
git clone https://github.com/<your-username>/epicbook-prod.git
cd epicbook-prod
2️⃣ Provision Infrastructure using Terraform
bash
Copy code
cd terraform
terraform init
terraform apply -auto-approve
This creates:

EC2 instance

Security group

Key pair

Once deployed, note the public IP of your EC2 instance.

3️⃣ Deploy the Application using Ansible
bash
Copy code
cd ../ansible
ansible-playbook -i inventory.ini playbook.yml
The playbook will:

Install Python, Node.js 20, and MariaDB

Clone EpicBook from GitHub

Initialize database schema and seed data

Create and start a systemd service for the app

🧠 Common Issues & Debugging
🔸 1. dnf python module not found
Fix: Ensure your instance uses Amazon Linux 2023 (supports DNF with Python 3.9+).

Update Terraform:

hcl
Copy code
ami = "ami-0dfcb1ef8550277af"  # Amazon Linux 2023
🔸 2. nvm: command not found or 404 error
Cause: Old NVM version link (v0.39.8) deprecated.

Fix: Use latest version:

bash
Copy code
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
🔸 3. Disk space error during MariaDB installation
Fix: Increase root volume size in Terraform:

hcl
Copy code
root_block_device {
  volume_size = 20
  volume_type = "gp3"
}
🧾 Folder Structure
css
Copy code
epicbook-prod/
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── ansible/
│   ├── inventory.ini
│   ├── playbook.yml
│   └── roles/
│       └── epicbook/
│           └── tasks/main.yml
│
└── README.md
✅ Verification
After the playbook completes:

SSH into the instance:

bash
Copy code
ssh -i epicbook-key.pem ec2-user@<EC2_PUBLIC_IP>
Check the running service:

bash
Copy code
sudo systemctl status epicbook
Visit the app in your browser:

cpp
Copy code
http://<EC2_PUBLIC_IP>:3000
You should see the EpicBook homepage 🎉

🧹 Cleanup
When you’re done, destroy all AWS resources:

bash
Copy code
cd terraform
terraform destroy -auto-approve
📚 Key Learnings
Integrated Terraform + Ansible workflow for seamless provisioning and deployment

Debugged version issues with NVM and Node.js installation

Learned to manage systemd services for Node.js apps

Improved understanding of cloud automation pipelines

🙌 Credits
Project inspired by the DevOps Cohort assignments.
Base application: TheEpicBook