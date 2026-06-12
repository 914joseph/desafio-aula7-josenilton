# outputs.tf

# ─── REDE ─────────────────────────────────────────────────────────────────────

output "vpc_id" {
  description = "ID da VPC principal"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs das subnets públicas"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs das subnets privadas"
  value       = aws_subnet.private[*].id
}

# ─── SECURITY GROUPS ──────────────────────────────────────────────────────────

output "sg_web_app_id" {
  description = "ID do Security Group web/app (EC2)"
  value       = aws_security_group.web_app.id
}

output "sg_rds_id" {
  description = "ID do Security Group do RDS"
  value       = aws_security_group.rds.id
}

# ─── COMPUTE ──────────────────────────────────────────────────────────────────

output "ec2_public_ip" {
  description = "IP público da instância EC2"
  value       = aws_instance.web.public_ip
}

output "ec2_public_dns" {
  description = "DNS público da EC2 (para testar no navegador)"
  value       = aws_instance.web.public_dns
}

output "lambda_function_name" {
  description = "Nome da função Lambda"
  value       = aws_lambda_function.api.function_name
}

output "api_gateway_url" {
  description = "URL do API Gateway para POST /"
  value       = aws_apigatewayv2_stage.default.invoke_url
}

# ─── STORAGE ──────────────────────────────────────────────────────────────────

output "rds_endpoint" {
  description = "Endpoint de conexão do RDS (host:porta)"
  value       = aws_db_instance.postgres.endpoint
}

output "rds_db_name" {
  description = "Nome do banco de dados"
  value       = aws_db_instance.postgres.db_name
}

output "s3_bucket_name" {
  description = "Nome do bucket S3"
  value       = aws_s3_bucket.main.bucket
}

output "s3_bucket_arn" {
  description = "ARN do bucket S3"
  value       = aws_s3_bucket.main.arn
}

output "dynamodb_table_name" {
  description = "Nome da tabela DynamoDB"
  value       = aws_dynamodb_table.pedidos.name
}