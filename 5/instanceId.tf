output "instance_id" {
  description = "ID da instância EC2 simulada pelo LocalStack"
  value       = aws_instance.web.id
}

output "ami_id" {
  description = "AMI usada pela instância"
  value       = var.ami_id
}

output "web_url" {
  description = "URL local do site executado no container Docker"
  value       = "http://localhost:${var.web_port}"
}