variable "aws_region" {
  description = "AWS region for the OIDC provider and role"
  type        = string
  default     = "us-east-1"
}

variable "github_repository" {
  description = "GitHub repository slug in the form owner/repo"
  type        = string
}

variable "allowed_branches" {
  description = "Branches allowed to assume the role"
  type        = list(string)
  default     = ["dev", "qa"]
}
