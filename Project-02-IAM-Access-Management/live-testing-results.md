# Live console results

**Five of five users passed** according to the lab operator. All five completed sign-in with MFA. The table summarizes the reported match against the planned checks. No independent AWS logs or screenshots were supplied.

| User | Expected successful operations | Expected access denial | Reported result |
|---|---|---|---|
| john.dev | View EC2, stop and start the designated training server | List S3 buckets | Pass |
| mary.storage | List buckets, open the project bucket, upload, download and delete a disposable file | View EC2 instances | Pass |
| peter.audit | Inspect EC2, security groups and volumes, download a sample file | Upload a new file | Pass |
| james.intern | View EC2 instances | List security groups, S3 buckets and IAM users | Pass |
| alice.devops | Inspect EC2, reboot a training instance, upload, download and tag a sample object | List IAM users | Pass |

## Repeat the checks

Use the IAM sign-in URL in a fresh private session for each user. Verify the identity and region. Use separate sample keys for each upload. Check the service response rather than the presence of a console button. A denied operation passes only when the requested action was expected to fail for lack of permission.

Schedule downtime before stopping or rebooting a disposable server. Verify its public address and website after restart. For Mary's deletion test, leave Show versions off and verify the delete marker as an administrator. Keep termination and permanent deletion tests in the simulator.
