resource "aws_db_instance" "this" {
  identifier                 = "prod-orders-db"
  engine                     = "postgres"
  engine_version             = "15"
  instance_class             = "db.r6g.large"
  snapshot_identifier        = var.snapshot_identifier
  auto_minor_version_upgrade = true
  deletion_protection        = true
  skip_final_snapshot        = false
  final_snapshot_identifier  = "prod-orders-db-final-snapshot"

  lifecycle {
    prevent_destroy = true
    ignore_changes = [
      snapshot_identifier,
      engine_version,
    ]
  }
}
