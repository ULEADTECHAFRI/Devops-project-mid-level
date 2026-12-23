# Diagnosis and cleanup

| Symptom | First check |
|---|---|
| MFA code rejected | Confirm the user entry and phone clock. Never share the enrollment secret. |
| No instances visible | Confirm region and DescribeInstances access. |
| Start fails | Compare region, account and instance ID with the policy ARN. |
| S3 upload denied | Check PutObject against the object path, bucket policy and encryption requirements. |
| Unexpected access | Review all user and group grants and resource policies. A missing Allow in one policy cannot cancel another grant. |
| Simulator and console disagree | Check the exact failed API action, permissions boundary, organization controls and request conditions. Retry after IAM changes propagate. |

## Retire the lab

1. Save redacted evidence. Exclude sign-in URLs, secrets, credentials and MFA QR codes.
2. Disable temporary console access. Remove lab-only credentials, MFA associations and group memberships before deleting the five test users. Detach and remove unused policies and groups. Review any account-wide password settings with the administrator.
3. Keep resources required for later projects. After confirming retention needs, remove disposable S3 versions and delete markers before deleting an unused bucket. Stop or terminate unneeded training servers and review remaining volumes, images and snapshots.

EC2 runtime, public IPv4, EBS storage, S3 requests and retained object versions may incur charges. Cleanup is a checklist and has not been verified.
