variable "cloudflare_account_id" {
  type = string
}

variable "zone_id" {
  type = string
}

module "osdi" {
  source = "https://github.com/xaclabs/osdi/releases/download/v0.1.1/osdi-cloudflare-v0.1.1.zip"

  cloudflare_account_id = var.cloudflare_account_id
  zone_id               = var.zone_id
  domain                = "contrib.xaclabs.dev"
  site_name             = "XaC Labs"
  orgs                  = ["xaclabs"]
}

output "cloudflare_account_id" {
  value = module.osdi.cloudflare_account_id
}

output "public_url" {
  value = module.osdi.public_url
}

output "d1_database_id" {
  value = module.osdi.d1_database_id
}

output "migrations_dir" {
  value = module.osdi.migrations_dir
}

output "admin_token" {
  value     = module.osdi.admin_token
  sensitive = true
}
