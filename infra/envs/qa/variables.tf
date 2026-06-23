variable "aws_region" {
  description = "AWS region for this environment"
  type        = string
  default     = "us-east-1"
}

variable "ecr_repository" {
  description = "ECR repository name"
  type        = string
}

variable "container_image" {
  description = "Container image URI"
  type        = string
}

variable "desired_count" {
  description = "Number of tasks"
  type        = number
  default     = 1
}

variable "cpu" {
  description = "Task CPU"
  type        = number
  default     = 512
}

variable "memory" {
  description = "Task memory MiB"
  type        = number
  default     = 1024
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}
