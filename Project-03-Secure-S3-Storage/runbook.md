# Console setup and recovery

1. In S3, create a general purpose bucket with Bucket owner enforced, all four Block Public Access settings enabled, SSE-S3 and versioning. Create the five prefixes in the [matrix](README.md). Upload one fictional text file per prefix.
2. In IAM, create one group per department and a separate console test user for each. Enroll MFA before attaching the matching custom JSON policy. Check for other grants. Use a separate authorized training identity for recovery and configuration inspection.
3. In S3 → Permissions, merge the statement from [bucket-https.json](bucket-https.json) into the existing policy. It denies non-TLS requests from non-service principals. The service exception accommodates redacted network context. Anonymous denial alone cannot isolate this rule.
4. Test each user in a separate session. Try listing another department and reading a known unauthorized key in the simulator. Use disposable objects for write tests. Compare results with the matrix.
5. In Management → Lifecycle rules, reproduce the five rules below. Review existing rules first. Applying an entire lifecycle configuration replaces the previous configuration.

| Scope | Rule | Operational consequence |
|---|---|---|
| finance/ | Standard-IA at 30 days | Retrieval charges may apply |
| backups/ | Glacier Flexible Retrieval at 90 days | Restore archived objects before reading |
| lifecycle-tests/ | Expire noncurrent versions after 90 noncurrent days and retain three newer noncurrent versions | Permanent deletion requires both conditions |
| lifecycle-tests/ | Remove expired delete markers | No underlying versions may remain |
| Entire bucket | Abort unfinished multipart uploads after seven days | Long-running uploads may be interrupted |

Lifecycle processing is asynchronous. Under default transition settings, objects smaller than 128 KB generally stay in their current class. Each retained version incurs storage costs.

## Restore a report

Use a disposable key under finance/. Upload original, approved and corrupted text to the same key. Record the approved version ID. With Show versions on, download that version, check its contents and upload it under the original key. This creates a fourth version while preserving history.

With Show versions off, delete only the test object. Turn Show versions on and verify that the latest entry is a delete marker. Remove only that marker after checking its type and version ID. Download the reappearing current file and compare it with the approved copy. Deleting a data version permanently would lose that version.

## Share one file

Select a fictional document → Actions → Share with a presigned URL → 15 minutes. Test the unsigned URL anonymously, then the signed URL in a separate session. Retry the original signed request after expiration without using the browser cache. Anyone with the link can reuse it until it expires or the credentials lose validity. Existing downloads persist.

## Retire the lab

Revoke temporary user access and remove lab-only policies and groups. Check for resources needed by later projects. With approval, remove disposable object versions and delete markers, abort abandoned uploads and delete an unused empty bucket. Keep versioned data until retention obligations are satisfied. Never publish signed URLs, logs or MFA secrets.
