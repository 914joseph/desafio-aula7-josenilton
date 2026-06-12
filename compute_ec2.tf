# ─── DATA SOURCE: AMI Amazon Linux 2023 ──────────────────────────────────────

data "aws_ami" "amazon_linux_2023" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name = "name"


    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

# ─── IAM ROLE ────────────────────────────────────────────────────────────────

data "aws_iam_policy_document" "ec2_assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "ec2_ssm" {
  name               = "role-ec2-ssm"
  assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json

  tags = {
    Name = "role-ec2-ssm"
  }
}

resource "aws_iam_role_policy_attachment" "ssm_core" {
  role       = aws_iam_role.ec2_ssm.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "ec2_ssm" {
  name = "profile-ec2-ssm"
  role = aws_iam_role.ec2_ssm.name
}

# ─── EC2 ─────────────────────────────────────────────────────────────────────

resource "aws_instance" "web" {

  ami           = data.aws_ami.amazon_linux_2023.id
  instance_type = var.ec2_instance_type


  subnet_id = aws_subnet.public[0].id


  associate_public_ip_address = true


  vpc_security_group_ids = [aws_security_group.web_app.id]


  iam_instance_profile = aws_iam_instance_profile.ec2_ssm.name

  user_data = <<-EOF
  #!/bin/bash
  dnf update -y

  # Restart logo após o update — garante que o agente atualizado sobe limpo
  systemctl enable amazon-ssm-agent
  systemctl restart amazon-ssm-agent

  dnf install -y httpd
  echo "<h1>Desafio Aula 07 - EC2 funcionando!</h1>" > /var/www/html/index.html
  systemctl enable httpd
  systemctl start httpd
EOF

  user_data_replace_on_change = true

  tags = {
    Name = "ec2-web-desafio"
  }
}
