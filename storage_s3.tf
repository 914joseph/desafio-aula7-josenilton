# ─── NOME ÚNICO COM SUFIXO ALEATÓRIO ─────────────────────────────────────────

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

# ─── BUCKET S3 ───────────────────────────────────────────────────────────────

resource "aws_s3_bucket" "main" {

  bucket = "s3-desafio-aula07-${random_id.bucket_suffix.hex}"

  # force_destroy = true permite terraform destroy mesmo com objetos no bucket
  force_destroy = true

  tags = {
    Name = "s3-desafio-aula07"
  }
}

# ─── VERSIONAMENTO ───────────────────────────────────────────────────────────

resource "aws_s3_bucket_versioning" "main" {
  bucket = aws_s3_bucket.main.id

  versioning_configuration {
    status = "Enabled"
  }
}

# ─── BLOCK PUBLIC ACCESS ─────────────────────────────────────────────────────

# Bloqueia TODO acesso público ao bucket, em 4 dimensões:
# 1. block_public_acls: ignora ACLs públicas
# 2. ignore_public_acls: ignora ACLs públicas existentes
# 3. block_public_policy: rejeita bucket policies que concedem acesso público
# 4. restrict_public_buckets: restringe acesso mesmo com policy pública

resource "aws_s3_bucket_public_access_block" "main" {
  bucket = aws_s3_bucket.main.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

# ─── SERVER-SIDE ENCRYPTION ──────────────────────────────────────────────────

resource "aws_s3_bucket_server_side_encryption_configuration" "main" {
  bucket = aws_s3_bucket.main.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256" # SSE-S3 (sem custo adicional)
    }
    bucket_key_enabled = true # Reduz custo de chamadas KMS
  }
}