output "load_balancer_dns" {
  description = "DNS name of the load balancer"
  value       = aws_lb.web_lb.dns_name
}

output "web_server_ips" {
  description = "Public IP addresses of web servers"
  value       = aws_instance.web_servers[*].public_ip
  # Bug 1: Exposing public IPs when instances should be in private subnets
}

# Bug 2: Missing database endpoint output
# Bug 3: Missing security group ID output
# Bug 4: Missing auto scaling group name output

output "database_password" {
  description = "Database password"
  value       = var.db_password
  # Bug 5: Exposing sensitive data in outputs
}

# Bug 6: Missing sensitive = true for sensitive outputs