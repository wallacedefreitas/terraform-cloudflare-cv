variable "cloudflare_api_token" {
  description = "API Token da Cloudflare"
  type        = string
}

variable "cloudflare_zone_id" {
  description = "Zone ID da Cloudflare"
  type        = string
}

variable "cloudflare_account_id" {
  description = "Account ID da Cloudflare"
  type        = string
}

variable "pages_project_name" {
  description = "Nome do projeto no Cloudflare Pages (gera <nome>.pages.dev)."
  type        = string
}

variable "pages_production_branch" {
  description = "Branch de produção (obrigatório no recurso Pages)."
  type        = string
  default     = "main"
}

variable "pages_custom_domain" {
  description = "Domínio customizado opcional (ex: site.exemplo.com). Deixe vazio para não criar."
  type        = string
}