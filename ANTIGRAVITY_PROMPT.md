# Paste this into Antigravity (open this project folder as the workspace first)

You are my DevOps engineer. This workspace already contains a finished project: a 3-page static website
(index.html, shelves.html, visit.html, style.css, images/), a Jenkinsfile, Terraform files in /terraform,
and jenkins/docker-compose.yml. Read README.md first. Do NOT rewrite the website, Jenkinsfile or Terraform
unless something fails; fix only what is broken and tell me what you changed.

My details (for the report/evidence only): Name: [YOUR NAME] | PRN: [YOUR PRN] | GitHub user: [YOUR GITHUB USERNAME]

## Your job: do the REMAINING part of the assignment
Assignment: Jenkins CI/CD + Terraform mini project. Show a Jenkins pipeline doing checkout, build, test and
deploy, plus Terraform provisioning on AWS. Deliver GitHub link, screenshots of every step, and demo material.

## Rules
1. SECURITY: never ask me to paste AWS keys in chat; never commit cicd-key, *.pem, terraform.tfstate or keys.
   When I must run `aws configure` or log in to a site, tell me and wait.
2. APPROVAL: ask me before `terraform apply`, before `terraform destroy`, and before `git push`.
3. COST: t2.micro only (t3.micro if the account requires it). Tell me the cost impact before apply.
4. Detect my OS first. If Windows, run Jenkins with `docker compose up -d` in /jenkins. Make sure the
   Jenkins container can use ssh and scp.
5. If a step fails, read the error, fix it, retry, and log what happened. Never skip a step silently.

## Steps
1. Check git, terraform, aws cli, docker and gh are installed; list what is missing before continuing.
2. Run `ssh-keygen -t rsa -b 4096 -f cicd-key -N ""` in the project root.
3. Ask me for my public IP and set `ssh_cidr` in terraform/terraform.tfvars to "<IP>/32".
4. Confirm AWS CLI works (`aws sts get-caller-identity`); if not, ask me to run `aws configure`.
5. In /terraform run: terraform fmt, init, validate, plan, then (after my approval) apply. Save outputs.
6. Put the `public_ip` into EC2_IP in the Jenkinsfile.
7. Create the GitHub repo "pagefold-cicd-terraform" (gh CLI, or guide me), commit, and push after approval.
8. Start Jenkins, unlock it, install suggested plugins + "SSH Agent".
9. Add credential: Kind "SSH Username with private key", ID `ec2-ssh`, username `ec2-user`, key = cicd-key.
10. Create Pipeline job "Pagefold-CI-CD": Pipeline script from SCM, Git, my repo URL, branch main, Jenkinsfile.
11. Build Now; confirm all 4 stages are green; open http://<public_ip> and confirm the site loads.
12. Change the heading on index.html (e.g. add "Now open on Sundays"), commit, push, run the pipeline again,
    confirm the live site updated.
13. DO NOT run terraform destroy until I say so (I still must record my video). When I say so, run it.

## Evidence (very important)
Create /evidence (it is git-ignored). Use the browser agent to take a numbered PNG screenshot at each step:
01 GitHub repo | 02 AWS IAM user + policy | 03 EC2 instance running | 04 security group rules |
05 Jenkins dashboard | 06 Jenkins plugins (SSH Agent) | 07 Jenkins credentials (hide the key) |
08 pipeline configuration | 09 Stage View all green | 10 Console Output SUCCESS |
11 live website at the EC2 IP | 12 second run + updated website | 13 terraform destroy result (later)
Also save the text output of terraform init, plan, apply and destroy as numbered .txt files.
You cannot screenshot my terminal, so tell me exactly when to run commands so I can capture them myself.

## Final output
- Summary of what you did, the EC2 IP, Jenkins URL and GitHub URL
- A table mapping each screenshot/log to the matching figure in my Word report
- A 5-minute demo-video script (app and repo, Jenkinsfile stages, Terraform files, apply, Jenkins build, live update)
- A list of anything I must do manually
