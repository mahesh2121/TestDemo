# SOLUTION: Pinned AMI ID + ignore_changes safeguard for controlled patching
resource "aws_instance" "this" {
  ami           = var.ami_id
  instance_type = "t3.medium"
  subnet_id     = var.subnet_id

  tags = {
    Name = "prod-app-server"
  }

  lifecycle {
    ignore_changes = [ami]
  }
}
