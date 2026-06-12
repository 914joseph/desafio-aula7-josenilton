resource "aws_dynamodb_table" "pedidos" {
  name         = "Pedidos"
  billing_mode = "PAY_PER_REQUEST"

  # ─── Chave Primária (Partition Key + Sort Key) ────────────────────────────

  hash_key  = "clienteId"
  range_key = "pedidoId"

  attribute {
    name = "clienteId"
    type = "S"
  }

  attribute {
    name = "pedidoId"
    type = "S"
  }

  # ─── GSI (Global Secondary Index) ────────────────────────────────────────

  attribute {
    name = "status"
    type = "S"
  }

  global_secondary_index {
    name = "status-index"

    hash_key = "status"

    projection_type = "ALL"
  }

  # ─── TTL (opcional mas útil) ──────────────────────────────────────────────

  # ttl {
  #   attribute_name = "expiresAt"
  #   enabled        = true
  # }

  point_in_time_recovery {
    enabled = false
  }

  tags = {
    Name = "dynamodb-pedidos"
  }
}