# ISSUE: No prevent_destroy, no deletion_protection, and snapshot_identifier
# or auto_minor_version_upgrade drift can force replacement or fail apply.
resource "aws_db_instance" "this" {
  identifier                 = "prod-orders-db"
  engine                     = "postgres"
  engine_version             = "15.4"
  instance_class             = "db.r6g.large"
  snapshot_identifier        = var.snapshot_identifier
  auto_minor_version_upgrade = true
  skip_final_snapshot        = false
}
