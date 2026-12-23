# IAM Policy Simulator

The operator completed simulations for all five users. This table records expected decisions for repeat testing. Individual simulator outputs were not supplied.

Select each user at [IAM Policy Simulator](https://policysim.aws.amazon.com/), include inherited policies, choose the service and actions, set resource ARNs and run the simulation.

| User | Expected allow | Expected implicit denial |
|---|---|---|
| John | StartInstances and StopInstances on a listed instance | StartInstances on an unlisted instance, TerminateInstances |
| Mary | PutObject on a lab object | PutObject in another bucket, DeleteObjectVersion |
| Peter | DescribeSecurityGroups, GetObject | StopInstances, PutObject |
| James | DescribeInstances | DescribeVolumes, ListBucket, CreateUser |
| Alice | RebootInstances, PutObjectTagging | DeleteBucket, RunInstances, AttachUserPolicy |

Use * for discovery, an actual instance ARN for lifecycle operations, the bucket ARN for ListBucket and a full object ARN for file actions. Inspect matching statements and missing context before interpreting a denial. Simulations do not authenticate users or execute operations. Resource policies and organization controls can affect live results.
