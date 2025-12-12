# Projeto DevOps — IaC + Pipeline Completo

Este projeto implementa Infraestrutura como Código (IaC) usando Terraform integrada ao GitHub Actions, permitindo:

Provisionar automaticamente um servidor (Droplet) via Terraform

Instalar Docker e Docker Compose automaticamente no boot

Usar backend remoto no Terraform Cloud

Realizar o deploy da aplicação no servidor criado

Pipeline CI/CD completo: Testes → Provisionamento → Deploy

# 1. Pré-requisitos de Infra (Secrets)

Para rodar o Terraform no GitHub Actions, são necessários os seguintes Secrets:

Secret	Descrição
DO_TOKEN	Token da DigitalOcean para criação do Droplet
TF_API_TOKEN	Token do Terraform Cloud (backend remoto)
SSH_PUBLIC_KEY	Chave SSH pública a ser injetada no servidor
SSH_PRIVATE_KEY	Chave SSH privada usada no deploy

Nenhum arquivo .tfvars, .tfstate ou .terraform deve ser versionado.

# 2. Provisionamento Automático (user_data)

O Droplet nasce 100% pronto, pois o Terraform usa Cloud-Init para:

Atualizar o sistema

Instalar Docker

Instalar Docker Compose

Ativar o serviço Docker

Injetar a chave SSH pública

Não é necessário configurar nada manualmente no servidor.

# 3. Estrutura do Projeto
```bash 
/
├── app/                     # Aplicação
├── infra/                   # Arquivos Terraform
│   ├── main.tf
│   ├── backend.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tfvars    # (local, ignorado)
└── .github/workflows/cicd.yml
```

# 4. Pipeline (GitHub Actions)

O workflow possui dois jobs:

1️⃣ provision-infra

Inicializa Terraform

Executa terraform apply -auto-approve

Captura o IP público criado

Exporta o IP para o próximo job

2️⃣ deploy

Recebe o IP provisionado

Conecta via SSH

Sobe a aplicação via Docker Compose

Tudo ocorre automaticamente a cada push na branch principal.

# 5. Execução Local (opcional)

Dentro da pasta infra/:

terraform init
terraform plan
terraform apply


Depois do apply:

ssh root@IP_DO_SERVIDOR

# 6. Entrega

O projeto atende aos requisitos:

-  ✔ Terraform com backend remoto
-  ✔ Servidor criado com Docker no boot
-  ✔ Pipeline CI/CD + Provisionamento (Actions)
-  ✔ Outputs retornando o IP
-  ✔ Repositório organizado com pasta infra/
