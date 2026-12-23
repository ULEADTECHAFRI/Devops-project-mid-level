#!/usr/bin/env bash
set -euo pipefail
umask 077
: "${BUCKET:?Set BUCKET to the training bucket name}"
[[ "$BUCKET" =~ ^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$ ]] || exit 2
export AWS_PAGER=""
base="$HOME/Project-03-AWS-CLI"
src="$base/uploads"
dest="s3://$BUCKET/cli-tests/automated-sync/"
[[ -d "$src" ]] || { echo "Missing $src" >&2; exit 1; }
case "${1:-}" in
  '') flags=(--dryrun) ;;
  --apply) flags=() ;;
  *) echo 'Usage: bash s3-management.sh [--apply]' >&2; exit 2 ;;
esac
exec > >(tee -a "$base/s3-management.log") 2>&1
echo "Run started $(date -u)"
owner=$(aws sts get-caller-identity --query Account --output text)
for op in get-bucket-versioning get-bucket-encryption get-public-access-block get-bucket-lifecycle-configuration; do
  aws s3api "$op" --bucket "$BUCKET" --expected-bucket-owner "$owner"
done
aws s3 sync "$src/" "$dest" --no-follow-symlinks "${flags[@]}"
aws s3 ls "$dest" --recursive --human-readable --summarize
echo "Run completed $(date -u)"
