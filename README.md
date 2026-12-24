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
| `infra/` | Zero-secret Cloudflare Terraform stack pinned to `osdi-cloudflare-v0.2.4.zip` (default local state) |

## Day-1 Deployment (on a trusted machine)

Make sure `xaclabs/.osdi` is **Public** on GitHub (OSDI ignores private repo webhooks), then run:

```bash
# 1. Install pinned toolchain (osdi v0.2.4, terraform, node, cf)
mise trust && mise install

# 2. Run the interactive setup wizard (choose Self-hosted · Cloudflare)
osdi setup
```

`osdi setup` visibly reports every check and walks you step-by-step through:
1. Verifying `mise`, `terraform`, and `cf`;
2. Collecting gitignored `zone_id` + `cloudflare_account_id` (`infra/terraform.tfvars`) and a disposable 3-permission `CLOUDFLARE_API_TOKEN` (validated live in memory, never written to disk);
3. Applying Terraform (`keep_bindings = ["secret_text"]`, zero secrets in `tfstate`);
4. Running explicit D1 SQL migrations via `cf`;
5. Creating the read-only GitHub App + Ed25519 signing key (+ optional Discord bot) and pushing them atomically to Cloudflare Worker Secrets (zero secrets in D1);
6. Verifying `https://contrib.xaclabs.dev/api/v1/health` and printing the GitHub App installation link.

## Governance & Day-2 Operations

```bash
mise run validate   # validate YAML syntax and cross-file references
osdi plan           # read-only diff against live GitHub
osdi apply          # human-confirmed local apply to GitHub
mise run apply      # upgrade/re-apply Terraform infrastructure
mise run migrate    # explicitly apply D1 SQL migrations
mise run setup      # re-run interactive wizard or maintenance menu
```
