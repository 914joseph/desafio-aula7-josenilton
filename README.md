# Desafio Aula 07 — Infra AWS com Terraform

Infraestrutura completa na AWS provisionada com um único `terraform apply`, dentro do Free Tier, na região `us-east-1`.

---

## Recursos criados

### Rede
- VPC `10.0.0.0/16` com DNS habilitado
- 2 subnets públicas — `10.0.1.0/24` (us-east-1a) e `10.0.2.0/24` (us-east-1b)
- 2 subnets privadas — `10.0.11.0/24` (us-east-1a) e `10.0.12.0/24` (us-east-1b)
- Internet Gateway + route table pública
- Route table privada (sem rota de saída)

### Segurança
- Security Group web/app — entrada HTTP (80) e HTTPS (443)
- Security Group RDS — entrada PostgreSQL (5432) apenas do SG web/app

### Compute
- EC2 `t3.micro` com Amazon Linux 2023, Apache HTTP Server via user_data
- IAM Role + `AmazonSSMManagedInstanceCore` + Instance Profile (acesso via SSM, sem SSH)
- Lambda Node.js 20 (`index.handler`) com role `AWSLambdaBasicExecutionRole`
- API Gateway HTTP v2 com rota `POST /` integrada à Lambda

### Storage
- RDS PostgreSQL 15, `db.t3.micro`, single-AZ, 20 GB gp2, sem acesso público
- S3 com versionamento e Block Public Access total habilitados
- DynamoDB `Pedidos` — billing PAY_PER_REQUEST, PK `clienteId`, SK `pedidoId`, GSI `status-index`

---

## Pré-requisitos

- Conta AWS (Free Tier)
- AWS CLI autenticado (`aws configure`)
- Terraform >= 1.5

---

## Estrutura do projeto

```
desafio-aula7-josenilton/
├── versions.tf
├── variables.tf
├── terraform.tfvars
├── network.tf
├── security_groups.tf
├── compute_ec2.tf
├── compute_lambda.tf
├── storage_rds.tf
├── storage_s3.tf
├── storage_dynamodb.tf
├── outputs.tf
└── lambda/
    └── index.js
```

---

## Como executar

```bash
terraform fmt
terraform init
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

Para destruir toda a infraestrutura:

```bash
terraform destroy
```

---

## Outputs

| Output | Descrição |
|---|---|
| `vpc_id` | ID da VPC |
| `public_subnet_ids` | IDs das subnets públicas |
| `private_subnet_ids` | IDs das subnets privadas |
| `sg_web_app_id` | ID do Security Group web/app |
| `sg_rds_id` | ID do Security Group RDS |
| `ec2_public_ip` | IP público da EC2 |
| `rds_endpoint` | Endpoint do RDS |
| `s3_bucket_name` | Nome do bucket S3 |
| `api_gateway_url` | URL do API Gateway |
| `dynamodb_table_name` | Nome da tabela DynamoDB |

---

## Evidências

### terraform apply

<img width="2412" height="1410" alt="Captura de tela 2026-06-12 093155" src="https://github.com/user-attachments/assets/369ab137-4660-4134-bf6d-ed2d0616f5df" />

<img width="2414" height="1516" alt="Captura de tela 2026-06-12 093215" src="https://github.com/user-attachments/assets/54798988-8a51-40f8-9d22-c7b026e1b847" />

<img width="2412" height="1522" alt="Captura de tela 2026-06-12 093231" src="https://github.com/user-attachments/assets/836bc053-405f-41d5-a1e4-069a7e38bb4c" />

<img width="2408" height="1522" alt="Captura de tela 2026-06-12 093252" src="https://github.com/user-attachments/assets/8c9e23ec-f54a-4161-ac77-296e9179ed3e" />


### terraform destroy

<img width="2468" height="1540" alt="Captura de tela 2026-06-12 094610" src="https://github.com/user-attachments/assets/abb9fccd-3c81-4966-a8ed-dd0bee96cd10" />

<img width="2460" height="1538" alt="Captura de tela 2026-06-12 094626" src="https://github.com/user-attachments/assets/51f469e4-03e1-4095-985c-eaf19bf0e2c2" />

<img width="2466" height="1534" alt="Captura de tela 2026-06-12 094642" src="https://github.com/user-attachments/assets/02963463-7100-4c6c-8cca-b560c7795ae2" />

<img width="2460" height="1534" alt="Captura de tela 2026-06-12 094700" src="https://github.com/user-attachments/assets/21470fb7-868c-44fa-af62-f2110233f186" />

<img width="2464" height="1540" alt="Captura de tela 2026-06-12 094716" src="https://github.com/user-attachments/assets/e321a058-275f-4526-a6d7-db1cd1bdf6e2" />

<img width="2466" height="1538" alt="Captura de tela 2026-06-12 094733" src="https://github.com/user-attachments/assets/a712357e-74fd-4e37-ab6b-c5dcbf2142ba" />

<img width="2458" height="1536" alt="Captura de tela 2026-06-12 094751" src="https://github.com/user-attachments/assets/2e3133b9-c269-4539-9434-6183a991201d" />

<img width="2460" height="1534" alt="Captura de tela 2026-06-12 094809" src="https://github.com/user-attachments/assets/07deb41b-5896-4416-b093-5e1acf9cbb15" />

<img width="2458" height="1534" alt="Captura de tela 2026-06-12 094828" src="https://github.com/user-attachments/assets/e203d7eb-47d2-47da-a1d0-090afeb3cb46" />

<img width="2460" height="1536" alt="Captura de tela 2026-06-12 094844" src="https://github.com/user-attachments/assets/15810b1e-0459-4982-85bb-d0828a103cda" />

<img width="2458" height="1532" alt="Captura de tela 2026-06-12 094857" src="https://github.com/user-attachments/assets/516656bd-c99c-4307-a557-628ab1eb8c5a" />

<img width="2456" height="1532" alt="Captura de tela 2026-06-12 094911" src="https://github.com/user-attachments/assets/711f2c36-06c3-4a55-8abb-6c8ec342ff26" />

<img width="2456" height="1538" alt="Captura de tela 2026-06-12 094937" src="https://github.com/user-attachments/assets/57323cc3-28ca-4dbb-97d1-bac5c9b8efbd" />

<img width="2458" height="1532" alt="Captura de tela 2026-06-12 095003" src="https://github.com/user-attachments/assets/f1e78e7b-0c76-4c5e-8919-806194bd1bba" />

<img width="2462" height="1534" alt="Captura de tela 2026-06-12 095021" src="https://github.com/user-attachments/assets/38b25439-9fdf-4f42-a4c0-1d7b0c219cc2" />

<img width="2460" height="1534" alt="Captura de tela 2026-06-12 095037" src="https://github.com/user-attachments/assets/a16c11fe-cc26-4df4-8475-ced4ca654b08" />

<img width="2460" height="1536" alt="Captura de tela 2026-06-12 095049" src="https://github.com/user-attachments/assets/9f1ecd93-d17f-4c31-8896-3a547eddf071" />

<img width="2460" height="1534" alt="Captura de tela 2026-06-12 095105" src="https://github.com/user-attachments/assets/54131a0e-8740-40a3-8b66-a83bbda72aa2" />

<img width="2460" height="1534" alt="Captura de tela 2026-06-12 095121" src="https://github.com/user-attachments/assets/9c3a3426-6778-41dc-a595-d3f9470ded47" />

<img width="2456" height="1532" alt="Captura de tela 2026-06-12 095136" src="https://github.com/user-attachments/assets/99fcde1a-7c2d-4d1c-8924-5c2878014f86" />

<img width="2464" height="1534" alt="Captura de tela 2026-06-12 095149" src="https://github.com/user-attachments/assets/e7f5b4c0-32f7-4545-9e1c-8fc3061ea808" />





