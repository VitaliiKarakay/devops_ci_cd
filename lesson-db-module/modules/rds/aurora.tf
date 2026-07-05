resource "aws_rds_cluster" "this" {
  count = var.use_aurora ? 1 : 0

  cluster_identifier              = var.identifier
  engine                          = var.engine
  engine_version                  = var.engine_version
  database_name                   = var.db_name
  master_username                 = var.username
  master_password                 = var.password
  port                            = var.port
  db_subnet_group_name            = aws_db_subnet_group.this.name
  vpc_security_group_ids          = [aws_security_group.this.id]
  db_cluster_parameter_group_name = aws_rds_cluster_parameter_group.cluster[0].name
  storage_encrypted               = var.storage_encrypted
  backup_retention_period         = var.backup_retention_period
  preferred_backup_window         = var.backup_window
  preferred_maintenance_window    = var.maintenance_window
  deletion_protection             = var.deletion_protection
  skip_final_snapshot             = var.skip_final_snapshot
  apply_immediately               = var.apply_immediately
  final_snapshot_identifier       = var.skip_final_snapshot ? null : "${var.identifier}-final"

  lifecycle {
    precondition {
      condition     = var.engine == "aurora-postgresql"
      error_message = "Aurora mode requires engine = \"aurora-postgresql\"."
    }
  }

  tags = merge(local.common_tags, {
    Name = var.identifier
    Mode = "aurora"
  })
}

resource "aws_rds_cluster_instance" "writer" {
  count = var.use_aurora ? var.aurora_instance_count : 0

  identifier          = "${var.identifier}-${count.index + 1}"
  cluster_identifier  = aws_rds_cluster.this[0].id
  instance_class      = var.instance_class
  engine              = var.engine
  engine_version      = var.engine_version
  publicly_accessible = false
  apply_immediately   = var.apply_immediately

  tags = merge(local.common_tags, {
    Name = "${var.identifier}-${count.index + 1}"
    Role = count.index == 0 ? "writer" : "reader"
  })
}
