output "mode" {
  description = "Deployment mode: aurora or instance."
  value       = var.use_aurora ? "aurora" : "instance"
}

output "db_subnet_group_name" {
  description = "Name of the DB subnet group."
  value       = aws_db_subnet_group.this.name
}

output "security_group_id" {
  description = "Security group ID attached to the database."
  value       = aws_security_group.this.id
}

output "parameter_group_name" {
  description = "Parameter group name used by a standalone instance."
  value       = var.use_aurora ? null : aws_db_parameter_group.instance[0].name
}

output "cluster_parameter_group_name" {
  description = "Cluster parameter group name used by Aurora."
  value       = var.use_aurora ? aws_rds_cluster_parameter_group.cluster[0].name : null
}

output "endpoint" {
  description = "Writer endpoint of the created database."
  value       = var.use_aurora ? aws_rds_cluster.this[0].endpoint : aws_db_instance.this[0].address
}

output "reader_endpoint" {
  description = "Reader endpoint for Aurora, null for a standalone instance."
  value       = var.use_aurora ? aws_rds_cluster.this[0].reader_endpoint : null
}

output "port" {
  description = "Port exposed by the database."
  value       = var.use_aurora ? aws_rds_cluster.this[0].port : aws_db_instance.this[0].port
}

output "resource_id" {
  description = "Primary resource identifier."
  value       = var.use_aurora ? aws_rds_cluster.this[0].id : aws_db_instance.this[0].id
}
