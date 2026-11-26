# Pagefold Books: Jenkins CI/CD + Terraform on AWS

Static 3-page bookshop website, deployed to an AWS EC2 (Nginx) server by a Jenkins pipeline.
The EC2 server, key pair and security group are created with Terraform.

```
GitHub -> Jenkins (Checkout -> Build/Validate -> Test -> Deploy via SSH) -> EC2 + Nginx
                                                                              ^
                                                              provisioned by Terraform
```

## Layout
| Path | Purpose |
|------|---------|
| index.html, shelves.html, visit.html, style.css, images/ | The website |
| Jenkinsfile | CI/CD pipeline definition |
| terraform/ | main.tf, variables.tf, outputs.tf, terraform.tfvars |
| jenkins/docker-compose.yml | Optional: run Jenkins in Docker |
| ANTIGRAVITY_PROMPT.md | Instructions for the AI agent to finish the remaining work |

## Run order
1. `ssh-keygen -t rsa -b 4096 -f cicd-key` (project root, no passphrase)
2. `aws configure` (region ap-south-1)
3. `cd terraform && terraform init && terraform plan && terraform apply`
4. Put the `public_ip` output into `EC2_IP` in the Jenkinsfile, commit and push to GitHub
5. Start Jenkins, add SSH credential `ec2-ssh` (user `ec2-user`, key `cicd-key`), create pipeline "Pagefold-CI-CD" from SCM
6. Build Now, open `http://<public_ip>`
7. When finished: `terraform destroy`
