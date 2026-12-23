# Test record

The operator reported the following outcomes during the exercise. The policy templates and commands document how to repeat the checks. Raw AWS logs, screenshots and signed links are excluded.

| Check | Reported result |
|---|---|
| Private storage | Anonymous object retrieval denied. Encryption, versioning and public access protection configured. |
| Department isolation | All five users matched the [permission matrix](README.md), including management read-only access outside its own department and denied backup deletion. |
| Transport policy | HTTPS enforcement configured. A signed plaintext request was not independently tested. |
| Recovery | The deleted document was restored and matched the approved report with NGN 24,000,000 total revenue. |
| Lifecycle | Five rules enabled. Scheduled transitions and permanent expiry have no recorded execution results. |
| Temporary sharing | The signed download succeeded and the original link expired after 15 minutes. |
| CLI 01–03 | CLI v2, identity verification and listing passed. |
| CLI 04–07 | Single and bulk transfer, download and integrity comparison passed. |
| CLI 08–10 | Sync, copy, move and disposable deletion passed. |
| CLI 11–13 | Encryption, public access settings and version recovery passed. |
| CLI 14–16 | Presigning, lifecycle retrieval and Bash execution passed. |

The published script adds a preview mode and owner check to the training workflow. Cleanup remains a separate step.
