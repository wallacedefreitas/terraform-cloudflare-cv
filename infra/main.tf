resource "cloudflare_pages_project" "this" {
  account_id        = var.cloudflare_account_id
  name              = var.pages_project_name
  production_branch = var.pages_production_branch
}

resource "cloudflare_pages_domain" "this" {
  account_id   = var.cloudflare_account_id
  project_name = cloudflare_pages_project.this.name
  name         = var.pages_custom_domain
}

resource "cloudflare_dns_record" "pages_cname" {
  zone_id = var.cloudflare_zone_id
  name    = var.pages_custom_domain
  type    = "CNAME"
  content = cloudflare_pages_project.this.subdomain
  proxied = true
  ttl     = 1   
}

output "pages_project_name" {
  value       = cloudflare_pages_project.this.name
  description = "Nome do projeto Pages."
}

output "pages_pages_dev_subdomain" {
  value       = cloudflare_pages_project.this.subdomain
  description = "Subdomínio *.pages.dev gerado pelo projeto."
}

output "pages_custom_domain_status" {
  value       = var.pages_custom_domain
  description = "Status do domínio customizado no Pages (se configurado)."
}