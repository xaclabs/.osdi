# xaclabs/.osdi

Governance configuration for **XaC Labs** on [OSDI Cloud](https://app.osdi.cloud).

- **Live Hub**: [osdi.xaclabs.dev](https://osdi.xaclabs.dev)
- **OSDI Cloud Console**: [app.osdi.cloud](https://app.osdi.cloud)
- **Website**: [xaclabs.dev](https://xaclabs.dev)
- **OSDI Docs**: [osdi.cloud](https://osdi.cloud)

## Layout

| Path | Purpose |
| --- | --- |
| `osdi.yaml` | Organization metadata, repo defaults, and safety switches |
| `members.yaml` | Official members and cross-platform identities |
| `groups.yaml` | Teams and SIGs with optional GitHub Team mappings |
| `labels.yaml` | Shared repository label sets |
| `sources.yaml` | Optional read-only community channels (Discord / Slack) |
| `repos/*.yaml` | Managed public repositories |

## How it works

This repository is the single source of truth for the XaC Labs organization. It contains no secrets or infrastructure code: configuration is validated as plain YAML and synchronized by OSDI Cloud.

OSDI Cloud binds to this repository through a read-only GitHub App. Pushes to `main` are synced automatically to the live hub at [osdi.xaclabs.dev](https://osdi.xaclabs.dev), while pull requests run zero-secret YAML validation via GitHub Actions.

## Local Validation

```bash
mise trust && mise install
mise run validate
```

`mise run validate` runs `osdi validate` against the configuration files in this repository.
