variable "cloudflare_account_id" {
  type = string
}

variable "zone_id" {
  type = string
}

module "osdi" {
  source = "https://github.com/xaclabs/osdi/releases/download/v0.1.0/osdi-cloudflare-v0.1.0.zip"

  cloudflare_account_id = var.cloudflare_account_id
  zone_id               = var.zone_id
  domain                = "contrib.xaclabs.dev"
  site_name             = "XaC Labs"
  orgs                  = ["xaclabs"]
}

output "public_url" {
  value = module.osdi.public_url
}

output "d1_wrangler_config" {
  value = module.osdi.d1_wrangler_config
}

output "admin_token" {
  value     = module.osdi.admin_token
  sensitive = true
}
