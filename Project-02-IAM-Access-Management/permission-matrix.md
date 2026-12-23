# Actions granted by the five templates

EC2 discovery spans the account in the queried region. Instance operations target the two listed ARNs. S3 bucket names are visible account-wide to users with ListAllMyBuckets. Other S3 actions target the lab bucket or its objects.

A dash means the template grants no such permission. Other grants or explicit denials can change effective access.

| Action | John | James | Peter | Mary | Alice |
|---|---|---|---|---|---|
| ec2:DescribeAvailabilityZones | Allow | Allow | Allow | — | Allow |
| ec2:DescribeImages | — | — | — | — | Allow |
| ec2:DescribeInstanceStatus | Allow | Allow | Allow | — | Allow |
| ec2:DescribeInstances | Allow | Allow | Allow | — | Allow |
| ec2:DescribeNetworkInterfaces | — | — | Allow | — | Allow |
| ec2:DescribeRegions | Allow | Allow | Allow | — | Allow |
| ec2:DescribeRouteTables | — | — | — | — | Allow |
| ec2:DescribeSecurityGroups | — | — | Allow | — | Allow |
| ec2:DescribeSnapshots | — | — | — | — | Allow |
| ec2:DescribeSubnets | — | — | Allow | — | Allow |
| ec2:DescribeVolumes | — | — | Allow | — | Allow |
| ec2:DescribeVpcs | — | — | Allow | — | Allow |
| ec2:RebootInstances | — | — | — | — | Allow |
| ec2:StartInstances | Allow | — | — | — | Allow |
| ec2:StopInstances | Allow | — | — | — | Allow |
| s3:AbortMultipartUpload | — | — | — | Allow | Allow |
| s3:DeleteObject | — | — | — | Allow | Allow |
| s3:DeleteObjectTagging | — | — | — | — | Allow |
| s3:GetBucketLocation | — | — | Allow | Allow | Allow |
| s3:GetBucketPolicyStatus | — | — | Allow | — | Allow |
| s3:GetBucketPublicAccessBlock | — | — | Allow | — | Allow |
| s3:GetBucketVersioning | — | — | Allow | Allow | Allow |
| s3:GetEncryptionConfiguration | — | — | Allow | — | Allow |
| s3:GetObject | — | — | Allow | Allow | Allow |
| s3:GetObjectTagging | — | — | — | — | Allow |
| s3:GetObjectVersion | — | — | Allow | Allow | Allow |
| s3:ListAllMyBuckets | — | — | Allow | Allow | Allow |
| s3:ListBucket | — | — | Allow | Allow | Allow |
| s3:ListBucketMultipartUploads | — | — | — | — | Allow |
| s3:ListBucketVersions | — | — | Allow | Allow | Allow |
| s3:ListMultipartUploadParts | — | — | — | Allow | Allow |
| s3:PutObject | — | — | — | Allow | Allow |
| s3:PutObjectTagging | — | — | — | — | Allow |

None grants instance termination, bucket deletion, deletion of a specific object version or IAM administration.
