terraform {
  required_version = "1.13.4"
  required_providers {
    cloudflare = {
      source = "cloudflare/cloudflare"
      version = "5.12.0"
    }
  }
}

provider "cloudflare" {
  api_token = var.cloudflare_api_token
}