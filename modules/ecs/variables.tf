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
  description = "List of private subnet IDs for ECS tasks"
}

variable "alb_target_group_arn" {
  type        = string
  description = "ALB target group ARN"
}

variable "alb_security_group_id" {
  type        = string
  description = "ALB security group ID"
}
