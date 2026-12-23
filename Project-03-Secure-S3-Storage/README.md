# Project 3 · Secure company file storage on Amazon S3

UleadTech Africa used a private, versioned S3 bucket to separate five departments. Management could read Finance reports without editing them. Backup operators could upload and retrieve files without deleting them.

**Recovery result** — The operator recovered a deleted report and verified that its contents matched the approved version. A temporary download link worked without a recipient login and expired after 15 minutes.

[Console setup and recovery](runbook.md) · [Linux CLI exercises](cli.md) · [Test results](results.md)

## How access works

```mermaid
flowchart LR
  U[User with MFA] --> G[IAM group policy]
  C[Linux CLI with temporary credentials] --> S
  G --> S[Private S3 bucket]
  S --> D[Department prefixes]
  S --> V[Object versions]
  V --> L[Lifecycle rules]
  F[Finance signer] --> P[15 minute signed GET]
  P --> S
```

| Group and policy | Own prefix | Permissions on current documents | Other readable prefixes |
|---|---|---|---|
| [Finance-Team](finance-policy.json) | finance/ | Read, write, delete | None |
| [HR-Team](human-resources-policy.json) | human-resources/ | Read, write, delete | None |
| [Engineering-Team](engineering-policy.json) | engineering/ | Read, write, delete | None |
| [Management-Team](management-policy.json) | management/ | Read, write, delete | Finance, HR and Engineering |
| [Backup-Team](backups-policy.json) | backups/ | Read and write | None |

The policies allow console users to see account bucket names and top-level prefixes. Keep sensitive filenames out of the root. Prefix conditions restrict listing. Object ARNs separately restrict reads and writes. Other grants can expand access. No group receives permanent version deletion rights. A backup writer can still replace the current version.

## Reuse this lab

The [HTTPS bucket policy](bucket-https.json), five group policies and [lifecycle configuration](lifecycle-configuration.json) reconstruct the exercise. Replace YOUR-BUCKET-NAME locally in the six policy files. Review retention rules before use. The [Bash script](s3-management.sh) defaults to a dry run. Use only synthetic data in a sandbox.
