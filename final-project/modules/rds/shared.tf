locals {
  major_engine_version = split(".", var.engine_version)[0]
  parameter_family = var.parameter_group_family != null ? var.parameter_group_family : (
    var.use_aurora ? "aurora-postgresql${local.major_engine_version}" : "postgres${local.major_engine_version}"
  )
  common_tags = merge(
    {
      Name      = var.identifier
      ManagedBy = "Terraform"
      Module    = "rds"
    },
    var.tags
  )
}

resource "aws_db_subnet_group" "this" {
  name       = "${var.identifier}-subnet-group"
  subnet_ids = var.subnet_ids

  tags = merge(local.common_tags, {
    Name = "${var.identifier}-subnet-group"
  })
}

resource "aws_security_group" "this" {
  name        = "${var.identifier}-sg"
  description = "Security group for ${var.identifier} database access"
  vpc_id      = var.vpc_id

  tags = merge(local.common_tags, {
    Name = "${var.identifier}-sg"
  })
}

resource "aws_vpc_security_group_ingress_rule" "cidr" {
  for_each = toset(var.allowed_cidr_blocks)

  security_group_id = aws_security_group.this.id
  cidr_ipv4         = each.value
  from_port         = var.port
  ip_protocol       = "tcp"
  to_port           = var.port
}

resource "aws_vpc_security_group_ingress_rule" "security_group" {
  for_each = toset(var.allowed_security_group_ids)

  security_group_id            = aws_security_group.this.id
  referenced_security_group_id = each.value
  from_port                    = var.port
  ip_protocol                  = "tcp"
  to_port                      = var.port
}

resource "aws_vpc_security_group_egress_rule" "all" {
  security_group_id = aws_security_group.this.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_db_parameter_group" "instance" {
  count = var.use_aurora ? 0 : 1

  name   = "${var.identifier}-pg"
  family = local.parameter_family

  parameter {
    name         = "max_connections"
    value        = var.max_connections
    apply_method = "pending-reboot"
  }

  parameter {
    name  = "log_statement"
    value = var.log_statement
  }

  parameter {
    name  = "work_mem"
    value = var.work_mem
  }

  tags = merge(local.common_tags, {
    Name = "${var.identifier}-pg"
  })
}

resource "aws_rds_cluster_parameter_group" "cluster" {
  count = var.use_aurora ? 1 : 0

  name   = "${var.identifier}-cluster-pg"
  family = local.parameter_family

  parameter {
    name         = "max_connections"
    value        = var.max_connections
    apply_method = "pending-reboot"
  }

  parameter {
    name  = "log_statement"
    value = var.log_statement
  }

  parameter {
    name  = "work_mem"
    value = var.work_mem
  }

  tags = merge(local.common_tags, {
    Name = "${var.identifier}-cluster-pg"
  })
}
