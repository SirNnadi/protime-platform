output "instance_profile_name" {
  description = "EC2 instance profile name"
  value       = aws_iam_instance_profile.windows.name
}

output "role_arn" {
  description = "Windows EC2 IAM role ARN"
  value       = aws_iam_role.windows.arn
}