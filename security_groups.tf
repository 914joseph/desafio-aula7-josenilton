# ─── SG WEB/APP (EC2) ────────────────────────────────────────────────────────

resource "aws_security_group" "web_app" {
  name        = "web-app-sg"
  description = "Permite HTTP/HTTPS da internet"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "sg-web-app"
  }
}

resource "aws_vpc_security_group_ingress_rule" "web_http" {
  security_group_id = aws_security_group.web_app.id
  description       = "HTTP da internet"

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
  cidr_ipv4   = "0.0.0.0/0"
}

resource "aws_vpc_security_group_ingress_rule" "web_https" {
  security_group_id = aws_security_group.web_app.id
  description       = "HTTPS da internet"

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"
  cidr_ipv4   = "0.0.0.0/0"
}

resource "aws_vpc_security_group_egress_rule" "web_all_out" {
  security_group_id = aws_security_group.web_app.id
  description       = "All outbound traffic allowed"


  ip_protocol = "-1"
  cidr_ipv4   = "0.0.0.0/0"
}

# ─── SG RDS ──────────────────────────────────────────────────────────────────

resource "aws_security_group" "rds" {
  name        = "rds-sg" # ✅
  description = "Permite PostgreSQL apenas do SG web/app"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "sg-rds"
  }
}

resource "aws_vpc_security_group_ingress_rule" "rds_from_app" {
  security_group_id = aws_security_group.rds.id
  description       = "PostgreSQL apenas do SG web/app"

  from_port                    = 5432
  to_port                      = 5432
  ip_protocol                  = "tcp"
  referenced_security_group_id = aws_security_group.web_app.id
}

resource "aws_vpc_security_group_egress_rule" "rds_all_out" {
  security_group_id = aws_security_group.rds.id
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
}