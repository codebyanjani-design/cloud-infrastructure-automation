variable "environment" {
  type        = string
  description = "Environment name"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "List of private subnet IDs for RDS"
}

variable "ecs_security_group_id" {
  type        = string
  description = "ECS tasks security group ID"
}

variable "db_password" {
  type        = string
  description = "Password for the database"
  sensitive   = true
}
