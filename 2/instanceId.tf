variable "ami_id" {
  description = "AMI disponibilizada pelo LocalStack"
  type        = string
  default     = "ami-024f768332f0"
}

output "instance_id" {
  description = "ID da instância EC2 criada no LocalStack"
  value       = aws_instance.web.id
}

output "ami_id" {
  description = "AMI usada pela instância"
  value       = var.ami_id
}