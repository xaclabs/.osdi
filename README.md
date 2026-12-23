# xaclabs/.osdi

Governance configuration and Cloudflare deployment stack for **XaC Labs** powered by [OSDI](https://osdi.xaclabs.dev).

- **Platform**: [contrib.xaclabs.dev](https://contrib.xaclabs.dev)
- **Website**: [xaclabs.dev](https://xaclabs.dev)
- **OSDI Docs**: [osdi.xaclabs.dev](https://osdi.xaclabs.dev)

## Layout

| Path | Purpose |
| --- | --- |
| `osdi.yaml` | Organization metadata, repo defaults, and safety switches |
| `members.yaml` | Official members and cross-platform identities |
| `groups.yaml` | Teams and SIGs with optional GitHub Team mappings |
| `labels.yaml` | Shared repository label sets |
| `sources.yaml` | Optional read-only community channels (Discord / Slack) |
| `repos/*.yaml` | Managed public repositories |
| `infra/` | Cloudflare Terraform deployment pinned to `osdi-cloudflare-v0.1.1.zip` |

## Day-1 Deployment (on a trusted machine)

```bash
# 1. Install pinned osdi, terraform, node, and Cloudflare CLI (cf)
mise trust && mise install

# 2. In the Cloudflare Dashboard (no `cf auth login` required):
#    - Create the private `xaclabs-state` R2 bucket and a bucket-scoped R2 S3 API token
#    - Copy your Account ID and Zone ID
#    Then create the gitignored local config files:
cp infra/terraform.tfvars.example infra/terraform.tfvars
cp infra/backend.hcl.example infra/backend.hcl

# 3. Export the single disposable 3-permission Cloudflare API token plus R2 S3 credentials:
#    - Account | D1: Edit
#    - Account | Workers Scripts: Edit
#    - Zone (xaclabs.dev) | Workers Routes: Edit
export CLOUDFLARE_API_TOKEN="<disposable-3-permission-token>"
export AWS_ACCESS_KEY_ID="<r2-s3-access-key-id>"
export AWS_SECRET_ACCESS_KEY="<r2-s3-secret-access-key>"

# 4. Deploy infrastructure
terraform -chdir=infra init -backend-config=backend.hcl
terraform -chdir=infra apply

# 5. Apply D1 schema migrations explicitly via cf
#    mise run migrate reuses CLOUDFLARE_API_TOKEN and automatically injects
#    CLOUDFLARE_ACCOUNT_ID from Terraform output (overrides any existing `cf`
#    login profile safely).
mise run migrate

# 6. Connect read-only GitHub App (and optional Discord bot) locally
export OSDI_ADMIN_TOKEN="$(terraform -chdir=infra output -raw admin_token)"
osdi setup --endpoint https://contrib.xaclabs.dev
```

## Governance Workflow

```bash
mise run validate   # validate YAML syntax and cross-file references
osdi plan           # read-only diff against live GitHub
osdi apply          # human-confirmed local apply to GitHub
```
