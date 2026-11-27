# Version B (v2.0.0) changed the interpolation to "${var.org}-${var.app_name}-${var.env}-rds"
# This ForceNew change triggers DESTROY + RECREATE for every v1 consumer!
resource "aws_db_instance" "this" {
  identifier          = "${var.org}-${var.app_name}-${var.env}-rds"
  engine              = "postgres"
  engine_version      = "15.4"
  instance_class      = "db.t3.medium"
  allocated_storage   = 50
  username            = "appadmin"
  password            = var.db_password
  skip_final_snapshot = true
}
