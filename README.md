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

# 2. Prepare R2 bucket and gitignored infra/terraform.tfvars + infra/backend.hcl
#    (Optional: cf auth login && cf accounts list && cf zones list)
cf r2 buckets create --name xaclabs-state
cp infra/terraform.tfvars.example infra/terraform.tfvars
cp infra/backend.hcl.example infra/backend.hcl

# 3. Export temporary Cloudflare & R2 S3 credentials and deploy
terraform -chdir=infra init -backend-config=backend.hcl
terraform -chdir=infra apply

# 4. Apply D1 schema migrations explicitly via cf (zero temp config files)
mise run migrate

# 5. Connect read-only GitHub App (and optional Discord bot) locally
export OSDI_ADMIN_TOKEN="$(terraform -chdir=infra output -raw admin_token)"
osdi setup --endpoint https://contrib.xaclabs.dev
```

## Governance Workflow

```bash
mise run validate   # validate YAML syntax and cross-file references
osdi plan           # read-only diff against live GitHub
osdi apply          # human-confirmed local apply to GitHub
```
