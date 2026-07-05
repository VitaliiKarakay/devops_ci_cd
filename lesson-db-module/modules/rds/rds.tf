resource "aws_db_instance" "this" {
  count = var.use_aurora ? 0 : 1

  identifier                = var.identifier
  engine                    = var.engine
  engine_version            = var.engine_version
  instance_class            = var.instance_class
  db_name                   = var.db_name
  username                  = var.username
  password                  = var.password
  port                      = var.port
  allocated_storage         = var.allocated_storage
  storage_type              = var.storage_type
  storage_encrypted         = var.storage_encrypted
  multi_az                  = var.multi_az
  publicly_accessible       = var.publicly_accessible
  db_subnet_group_name      = aws_db_subnet_group.this.name
  vpc_security_group_ids    = [aws_security_group.this.id]
  parameter_group_name      = aws_db_parameter_group.instance[0].name
  backup_retention_period   = var.backup_retention_period
  backup_window             = var.backup_window
  maintenance_window        = var.maintenance_window
  deletion_protection       = var.deletion_protection
  skip_final_snapshot       = var.skip_final_snapshot
  apply_immediately         = var.apply_immediately
  final_snapshot_identifier = var.skip_final_snapshot ? null : "${var.identifier}-final"

  lifecycle {
    precondition {
      condition     = var.engine == "postgres"
      error_message = "Standalone mode requires engine = \"postgres\"."
    }
  }

  tags = merge(local.common_tags, {
    Name = var.identifier
    Mode = "instance"
  })
}
