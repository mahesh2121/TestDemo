locals {
  db_identifier = coalesce(
    var.identifier_override,
    "${var.org}-${var.app_name}-${var.env}-rds"
  )
}

resource "aws_db_instance" "this" {
  identifier                = local.db_identifier
  engine                    = "postgres"
  engine_version            = "15.4"
  instance_class            = "db.t3.medium"
  allocated_storage         = 50
  username                  = "appadmin"
  password                  = var.db_password
  skip_final_snapshot       = false
  final_snapshot_identifier = "${local.db_identifier}-final"

  lifecycle {
    prevent_destroy = true
  }
}
