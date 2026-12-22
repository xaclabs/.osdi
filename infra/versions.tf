terraform {
  required_version = ">= 1.5.0"

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  # Cloudflare R2 / AWS S3 / MinIO S3-compatible remote state.
  # Pass bucket, key, region and endpoints via a gitignored backend.hcl:
  #   terraform -chdir=infra init -backend-config=backend.hcl
  backend "s3" {}
}

provider "cloudflare" {}
