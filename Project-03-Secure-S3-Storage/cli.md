# Linux and AWS CLI v2

Use CloudShell or a temporary training role in the bucket owner account. For local IAM Identity Center sessions, select the configured AWS profile and sign in with aws sso login. Run from the project directory. Use a fresh training directory and check the account before writing.

```bash
export BUCKET=replace-with-training-bucket
export AWS_PAGER=""
aws --version
aws sts get-caller-identity
aws s3 ls "s3://$BUCKET/"
base="$HOME/Project-03-AWS-CLI"
mkdir -p "$base"/{uploads,downloads}
echo 'Approved test report' > "$base/uploads/company.txt"
echo 'Sample engineering notes' > "$base/uploads/engineering.txt"
dest="s3://$BUCKET/cli-tests"
aws s3 cp "$base/uploads/company.txt" "$dest/company.txt"
aws s3 cp "$base/uploads/" "$dest/bulk/" --recursive
aws s3 cp "$dest/bulk/" "$base/downloads/" --recursive
cmp "$base/uploads/company.txt" "$base/downloads/company.txt"
aws s3 cp "$dest/company.txt" "$dest/disposable-copy.txt"
aws s3 mv "$dest/disposable-copy.txt" "$dest/disposable-renamed.txt"
aws s3 rm "$dest/disposable-renamed.txt" --dryrun
```

After checking the path, omit --dryrun only to delete the disposable copy. The versioned bucket retains previous data. Inspect the configuration and preview sync with the script below.

```bash
bash s3-management.sh
# Review the destination and local files first
bash s3-management.sh --apply
aws s3api head-object --bucket "$BUCKET" --key cli-tests/company.txt --query ServerSideEncryption
aws s3api get-bucket-policy-status --bucket "$BUCKET"
aws s3api get-bucket-policy --bucket "$BUCKET" --query Policy --output text
```

The script logs to ~/Project-03-AWS-CLI/s3-management.log. It reports settings and skips symlinks. Review output for Enabled versioning, AES256, four true public access flags and five enabled rules. Change one sample and preview again to check incremental sync.

## Recover a previous version

```bash
echo 'Test overwrite' | aws s3 cp - "$dest/company.txt"
aws s3api list-object-versions --bucket "$BUCKET" --prefix cli-tests/company.txt --output table
read -rp 'Approved version ID: ' version
aws s3api get-object --bucket "$BUCKET" --key cli-tests/company.txt --version-id "$version" "$base/downloads/recovered.txt"
cmp "$base/uploads/company.txt" "$base/downloads/recovered.txt" &&
  aws s3 cp "$base/downloads/recovered.txt" "$dest/company.txt"
```

Generate a link in a private terminal with logging disabled. Do not save the output in the repository.

```bash
aws s3 presign "$dest/company.txt" --expires-in 900
```
