output "alb_sg_id" {
  value = aws_security_group.alb.id
}

output "app_sg_id" {
  value = aws_security_group.app.id
}

output "db_sg_id" {
  value = aws_security_group.db.id
}

output "app_instance_profile_name" {
  value = aws_iam_instance_profile.app_ssm.name
}

output "db_secret_arn" {
  value = aws_secretsmanager_secret.db_credentials.arn
}
