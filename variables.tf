# ─── Rede ───────────────────────────────────────────────────────────────────

variable "vpc_cidr" {
  description = "CIDR block da VPC principal"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDRs das subnets públicas (uma por AZ)"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDRs das subnets privadas (uma por AZ)"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "azs" {
  description = "Availability Zones a usar"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

# ─── Compute ─────────────────────────────────────────────────────────────────

variable "ec2_instance_type" {
  description = "Tipo da instância EC2 (Free Tier: t3.micro)"
  type        = string
  default     = "t3.micro"
}

# ─── Storage / RDS ───────────────────────────────────────────────────────────

variable "db_name" {
  description = "Nome do banco de dados PostgreSQL"
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "Usuário master do RDS"
  type        = string
  default     = "dbadmin"
}

variable "db_password" {
  description = "Senha master do RDS — NÃO coloque o valor aqui, use terraform.tfvars"
  type        = string
  sensitive   = true # ← oculta o valor nos logs do plan/apply
  # Sem default: força o usuário a fornecer explicitamente
}

variable "db_instance_class" {
  description = "Classe da instância RDS (Free Tier: db.t3.micro)"
  type        = string
  default     = "db.t3.micro"
}