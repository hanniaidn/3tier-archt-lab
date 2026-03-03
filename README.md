# AWS 3-Tier Architecture Lab

Deploying a 3-tier app on AWS using ECS, Terraform, and Docker 

## Architecture
- Frontend: ECS EC2 behind a Public ALB in public subnets
- Backend: ECS EC2 behind an Internal ALB in private subnets
- Database: RDS MySQL Multi-AZ in private database subnets

