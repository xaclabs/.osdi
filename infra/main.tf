variable "zone_id" {
  type = string
}

variable "cloudflare_account_id" {
  type = string
}

module "osdi" {
  source = "https://github.com/xaclabs/osdi/releases/download/v0.2.4/osdi-cloudflare-v0.2.4.zip"

  zone_id               = var.zone_id
  cloudflare_account_id = var.cloudflare_account_id
  domain                = "contrib.xaclabs.dev"
  site_name             = "XaC Labs"
  orgs                  = ["xaclabs", "agore-dev"]
}

output "cloudflare_account_id" {
  value = module.osdi.cloudflare_account_id
}

output "worker_name" {
  value = module.osdi.worker_name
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
