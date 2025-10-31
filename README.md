# Terraform Cloudflare Static Page (Currículo em Markdown)

Este repositório é um projeto de testes para provisionamento e destruição de recursos na [Cloudflare Pages](https://pages.cloudflare.com/) utilizando [Terraform](https://www.terraform.io/). O objetivo é criar a infraestrutura necessária para hospedar uma página estática (meu currículo), que futuramente será deployada automaticamente via GitHub Actions.

## Objetivo

- Provisionar e destruir recursos Cloudflare (Pages, domínio customizado e DNS) de forma automatizada.
- Facilitar experimentações e aprendizado com Terraform e infraestrutura como código.
- Preparar o ambiente para deploy contínuo do currículo estático via GitHub Actions.

## Pré-requisitos

- [Docker Compose](https://docs.docker.com/compose/) instalado na máquina.
- Preencher o arquivo `infra/terraform.tfvars` com suas variáveis, usando como base o arquivo `infra/terraform.tfvars.example`.

> **Não é necessário instalar o Terraform localmente!**
> Todo o provisionamento é feito dentro de um container Docker.

## Como usar

1. Clone este repositório:
    ```sh
    git clone git@github.com:wallacedefreitas/terraform-cloudflare-cv.git
    cd terraform-cloudflare-cv
    ```

2. Copie o arquivo de variáveis de exemplo e preencha com seus dados:
    ```sh
    cp infra/terraform.tfvars.example infra/terraform.tfvars
    # Edite o arquivo infra/terraform.tfvars conforme necessário
    ```

3. Suba o container e acesse o shell do Terraform:
    ```sh
    docker compose up -d && docker exec -it terraform-cli sh
    ```

4. Execute os comandos Terraform:
    ```sh
    terraform init && terraform plan
    terraform apply -auto-approve
    terraform destroy -auto-approve
    ```

## Observações

- O deploy da página estática será realizado posteriormente via GitHub Actions.
- Este projeto é apenas para fins de estudo e testes.

---