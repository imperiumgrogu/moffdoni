terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "network" {
  source = "../../modules/network"

  name               = "leads-dev"
  vpc_cidr           = "10.0.0.0/16"
  public_subnet_cidrs = ["10.0.0.0/24", "10.0.1.0/24"]
  tags = merge({
    Environment = "dev"
  }, var.tags)
}

module "ecr" {
  source = "../../modules/ecr"

  repository_name = var.ecr_repository
  tags = merge({
    Environment = "dev"
  }, var.tags)
}

module "ecs_service" {
  source = "../../modules/ecs-service"

  name                    = "leads-dev"
  cluster_name            = "leads-dev-cluster"
  container_image         = var.container_image
  container_port          = 3000
  desired_count           = var.desired_count
  cpu                     = var.cpu
  memory                  = var.memory
  vpc_id                  = module.network.vpc_id
  subnet_ids              = module.network.public_subnet_ids
  alb_security_group_id   = module.network.alb_security_group_id
  service_security_group_id = module.network.service_security_group_id
  tags = merge({
    Environment = "dev"
  }, var.tags)
}

output "lb_dns_name" {
  value = module.ecs_service.load_balancer_dns_name
}
