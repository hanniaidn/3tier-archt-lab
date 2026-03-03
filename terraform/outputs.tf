# Outputs on terminal 

output "public_alb_dns" {
  description = "DNS name of the public ALB (copy to browser)"
  value       = aws_lb.public.dns_name
}

output "frontend_ecr_url" {
  description = "ECR URL for the frontend image"
  value       = aws_ecr_repository.frontend.repository_url
}

output "backend_ecr_url" {
  description = "ECR URL for the backend image"
  value       = aws_ecr_repository.backend.repository_url
}

output "rds_endpoint" {
  description = "Single DB endpoint (the RDS connection string host)"
  value       = aws_db_instance.main.endpoint
}
