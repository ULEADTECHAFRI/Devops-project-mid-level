# AWS console setup

Use an authorized sandbox with a disposable EC2 instance from Project 1. Keep the administrative session separate from the test sessions.

1. In IAM → User groups, create the five groups in the [project overview](README.md). Leave resource permissions empty initially.
2. In IAM → Users, create each user with console access and a unique temporary password. Require a password change at first login. Add each user to the matching group. Skip access keys.
3. Under each user's Security credentials, choose Assign MFA device → Authenticator app. Enroll a separate entry and verify two consecutive codes. The templates rely on console sign-in MFA. They contain no MFA condition for API requests.
4. Review IAM → Account settings → Password policy. The lab configuration uses 14 characters minimum, upper and lower case letters, a number, a symbol, self-service changes and 10-password history without scheduled expiration. This setting affects the whole account. Preserve stronger controls and record the previous settings.
5. Create a general purpose S3 bucket with all public access blocked, ACLs disabled, SSE-S3 and versioning enabled. Upload synthetic data at shared/company-info.txt and create engineering/ for the live tests.
6. Copy the templates to a private working directory. Replace YOUR-ACCOUNT-ID, YOUR-REGION, INSTANCE-ID-1, INSTANCE-ID-2 and YOUR-BUCKET-NAME. Remove the second instance ARN if only one server is available. Use the bucket name alone without an S3 URL.
7. In IAM → Policies → Create policy → JSON, paste each customized template. Review validation findings and save with the name in the overview. In User groups → Permissions → Add permissions → Attach policies, attach each policy to its group. Check inherited permissions under Users.
8. Run the simulator and live checks separately. Keep real identifiers and sign-in materials out of source control.
