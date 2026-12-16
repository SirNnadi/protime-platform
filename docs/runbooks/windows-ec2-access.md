# Windows EC2 Administration Runbook

## Purpose

Provide secure administrative access to ProTime Windows Server instances using AWS Systems Manager.

## Infrastructure

| Property | Value |
|---|---|
| Environment | Development |
| Region | us-east-1 |
| Operating System | Windows Server 2022 |
| Provisioning | Terraform |
| Remote Access | AWS Systems Manager |

## Prerequisites

- Authorized AWS IAM identity
- AWS CLI
- Session Manager plugin
- EC2 instance profile
- Running SSM Agent
- Outbound HTTPS connectivity

## Access Procedure

1. Retrieve the EC2 instance ID.

```bash
export INSTANCE_ID=$(terraform output -raw windows_instance_id)
```

2. Verify EC2 status checks.

```bash
aws ec2 wait instance-status-ok --instance-ids "$INSTANCE_ID"
```

3. Verify SSM managed node status.

```bash
aws ssm describe-instance-information \
  --filters "Key=InstanceIds,Values=$INSTANCE_ID"
```

4. Start a Session Manager session.

```bash
aws ssm start-session --target "$INSTANCE_ID"
```

5. Perform authorized administrative tasks.

6. Exit the session.

```powershell
exit
```

## Troubleshooting

If the instance is unavailable:

1. Verify EC2 instance state.
2. Inspect the IAM instance profile.
3. Validate subnet routing and security groups.
4. Verify connectivity to SSM endpoints.
5. Inspect SSM Agent status and logs using an authorized recovery method.

## Security Controls

- No inbound RDP or SSH access.
- Encrypted EBS storage.
- IMDSv2 required.
- IAM role-based AWS permissions.
- Infrastructure changes managed through Terraform.

## Known Limitations

- Single application server.
- Public IP used for outbound connectivity.
- Local Terraform state.
- No centralized session logging configured yet.
- Development environment only.
