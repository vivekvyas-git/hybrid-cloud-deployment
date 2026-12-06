# CloudVault — Hybrid Cloud Deployment Pipeline

A hybrid cloud proof-of-concept demonstrating automated CI/CD deployment, private/public workload bifurcation, editable firewall rules, and multi-hypervisor support.

## Architecture & Bifurcation
- **Private Cloud (Local Hypervisor):** VirtualBox VM running Docker + Kubernetes (k3s/Minikube) + UFW Firewall for sensitive internal records.
- **Public Cloud (AWS - ap-southeast-2):** AWS EC2 (public web portal) + AWS Lambda (serverless API) + editable Security Groups.
- **CI/CD Automation:** Jenkins Pipeline (no GitHub Actions) with interactive user input for Private/Public/Both deployment and automated Pass/Fail test cases.