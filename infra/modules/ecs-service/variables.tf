variable "name" {
  description = "Name prefix for ECS service resources"
  type        = string
}

variable "cluster_name" {
  description = "ECS cluster name"
  type        = string
}

variable "container_image" {
  description = "Container image URI"
  type        = string
}

variable "container_port" {
  description = "Container port for the task"
  type        = number
  default     = 3000
}

variable "desired_count" {
  description = "Number of Fargate tasks"
  type        = number
  default     = 1
}

variable "cpu" {
  description = "Task CPU units"
  type        = number
  default     = 512
}

variable "memory" {
  description = "Task memory MiB"
  type        = number
  default     = 1024
}

variable "vpc_id" {
  description = "VPC ID for ECS service"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for ECS service"
  type        = list(string)
}

variable "alb_security_group_id" {
  description = "ALB security group ID"
  type        = string
}

variable "service_security_group_id" {
  description = "Service security group ID"
  type        = string
}

variable "aws_region" {
  description = "AWS region for log configuration"
  type        = string
}

variable "tags" {
  description = "Tags for ECS resources"
  type        = map(string)
  default     = {}
}
