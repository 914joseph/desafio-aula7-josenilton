# ─── DB SUBNET GROUP ─────────────────────────────────────────────────────────

resource "aws_db_subnet_group" "main" {
  name        = "dbsg-desafio"
  description = "Subnet group para RDS PostgreSQL"

  subnet_ids = aws_subnet.private[*].id

  tags = {
    Name = "dbsg-desafio"
  }
}

# ─── RDS PostgreSQL ──────────────────────────────────────────────────────────

resource "aws_db_instance" "postgres" {
  # Identificador único da instância RDS da conta/região
  identifier = "rds-desafio-aula07"

  # Engine e versão
  engine         = "postgres"
  engine_version = "15.8"
  #engine_version = "15.4"   # não existe mais em us-east-1 — AWS remove versões antigas após um tempo

  # Classe da instância (Free Tier: db.t3.micro)
  instance_class = var.db_instance_class

  # Armazenamento
  allocated_storage = 20    # GB mínimo para gp2
  storage_type      = "gp2" # General Purpose SSD

  # max_allocated_storage = 0 desabilita o Storage Auto Scaling
  max_allocated_storage = 0

  # Banco e credenciais
  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  # Rede e segurança
  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.rds.id]

  # publicly_accessible = false → RDS NÃO recebe IP público
  # Só acessível de dentro da VPC (pelo SG que liberamos)
  publicly_accessible = false

  # Single-AZ: Free Tier não cobre Multi-AZ
  multi_az = false

  backup_retention_period = 0 # 0 = desabilita backup automático

  # Janela de manutenção (patches de segurança da AWS)
  maintenance_window = "Mon:04:00-Mon:05:00"

  # Desabilita deletion protection para poder fazer terraform destroy
  deletion_protection = false

  # skip_final_snapshot = true: não cria snapshot ao destruir
  skip_final_snapshot = true

  # Aplica mudanças imediatamente (sem janela de manutenção)
  apply_immediately = true

  tags = {
    Name = "rds-postgres-desafio"
  }
}