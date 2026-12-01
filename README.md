# github-repo-module-otf

An OpenTofu module for managing a GitHub repository while incorporating
[OpenSSF GitHub Configuration Best Practices](https://best.openssf.org/SCM-BestPractices/github/).

## Requirements

- OpenTofu >= 1.12
- Provider `opentofu/github` >= 6.13.0, < 7.0.0
- A token with admin access on every repository the module manages. A
  fine-grained token needs Administration: read and write
- The repository must already exist.

## Usage

```hcl
terraform {
  required_providers {
    github = {
      source  = "opentofu/github"
      version = "~> 6.13"
    }
  }
}

provider "github" {
  owner = "my-org"
}

module "repo_baseline" {
  source = "github.com/Varuna-S/github-repo-module-otf?ref=v0.1.0"

  repository_name = "my-repo"
  # sha_pinning_required = false
}
```

The token is read from `GITHUB_TOKEN`.

The calling configuration has to declare `opentofu/github` in its own
`required_providers`. Without it, the `provider "github"` block configures
`hashicorp/github` instead, and the module runs on a provider that never sees
your `owner` or token.

## What it enforces

| Setting | Effect |
| --- | --- |
| Ruleset on the default branch | Changes land through pull requests only, squash merge only. No force pushes or branch deletion. Commits must be signed. Review threads must be resolved before merging, and new pushes dismiss earlier approvals. There are no bypass actors, so this applies to admins too. |
| Workflow token | Read-only by default. Workflows cannot approve pull requests. |
| Actions | Enabled, but only GitHub-owned and Marketplace-verified actions run. Everything else is blocked. |
| Dependabot alerts | Enabled. |
| SHA pinning | Off by default. See `sha_pinning_required`. |

## Inputs

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `repository_name` | `string` | none, required | Name of the repository to apply the settings to. |
| `sha_pinning_required` | `bool` | `false` | Require actions and reusable workflows to be pinned to a full commit SHA. Workflows that still reference actions by tag fail once this is on. |

## Caveats

> [!NOTE]
> Rulesets on private repositories need a paid plan: GitHub Pro for personal
> accounts, Team or above for organizations. On a free plan the ruleset fails
> to apply to private repositories.

## Security

Report vulnerabilities privately. See [SECURITY.md](SECURITY.md).

## License

Apache 2.0. See [LICENSE](LICENSE).
