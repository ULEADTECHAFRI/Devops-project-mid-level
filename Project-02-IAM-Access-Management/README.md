# Project 2 · AWS IAM user and access management

Five training users signed into the AWS console with MFA. Each user inherited permissions through one group. The operator reported that **all five live tests matched the expected access**.

A developer could restart a designated server by stopping and starting it. An auditor could inspect that server and download a sample document, but could not upload a replacement. These checks tested both permitted work and the limits of each job.

## Access design

```mermaid
flowchart LR
  U[Training user] -->|Password and MFA| C[AWS console]
  U --> G[IAM group]
  G --> P[Customer managed policy]
  C --> E{AWS authorization}
  P --> E
  E -->|Allowed| R[EC2 or S3]
  E -->|Denied| D[Access denied]
```

| User | Group | Policy template |
|---|---|---|
| john.dev | Developers | [Developers-EC2-Policy](developers-policy.json) |
| mary.storage | Storage-Team | [Storage-Team-S3-Policy](storage-team-policy.json) |
| peter.audit | Auditors | [Auditors-ReadOnly-Policy](auditors-policy.json) |
| james.intern | Interns | [Interns-EC2-ViewOnly-Policy](interns-policy.json) |
| alice.devops | DevOps-Team | [DevOps-EC2-S3-Policy](devops-team-policy.json) |

## Reproduce the exercise

1. Follow the [console setup guide](implementation-guide.md) in an isolated AWS account.
2. Review the [permission matrix](permission-matrix.md) and compare the [simulator checks](simulator-results.md) with the [live login results](live-testing-results.md).
3. Use the [troubleshooting and cleanup guide](troubleshooting.md) before retiring the lab.

The JSON files reconstruct the exercise policies using placeholders. No credentials, real resource identifiers or authentication screenshots are included. For workforce access, prefer IAM Identity Center and temporary credentials.
