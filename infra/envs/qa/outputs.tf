output "lb_dns_name" {
  value = module.ecs_service.load_balancer_dns_name
}
