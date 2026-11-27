# Version A (v1.0.0) naming convention: "${var.env}-${var.app_name}-db"
resource "aws_db_instance" "this" {
  identifier          = "${var.env}-${var.app_name}-db"
  engine              = "postgres"
  engine_version      = "15.4"
  instance_class      = "db.t3.medium"
  allocated_storage   = 50
  username            = "appadmin"
  password            = var.db_password
  skip_final_snapshot = true
}
