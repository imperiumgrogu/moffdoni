# Moffdoni AWS OIDC PoC

A sample repository demonstrating GitHub Actions with GitHub OIDC to deploy a Node.js service to AWS.

## Structure

- `app/` — Node.js `leads` service with Docker support
- `.github/workflows/ci.yml` — GitHub Actions workflow for OIDC-based AWS deploy
- `infra/oidc/` — Terraform code to create the GitHub OIDC provider and IAM role

## Getting started

1. Create the GitHub OIDC provider and IAM role in AWS using Terraform:
   ```bash
   cd infra/oidc
   terraform init
   terraform apply -var="github_repository=OWNER/REPO"
   ```
2. In your GitHub repo settings, add secrets:
   - `AWS_REGION`
   - `AWS_ROLE_TO_ASSUME`
   - `ECR_REPOSITORY`
3. Push to `dev` or `qa` branches to deploy.

## App

The app serves a simple HTML page with the question "Which color do you like?" and two red buttons.
