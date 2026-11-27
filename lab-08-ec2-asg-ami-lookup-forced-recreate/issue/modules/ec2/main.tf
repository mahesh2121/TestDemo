# ISSUE: Whenever AWS releases a new AMI, this data source returns a new ID
# and forces Terraform to destroy & recreate the production EC2 instance!
data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_instance" "this" {
  ami           = data.aws_ami.al2023.id
  instance_type = "t3.medium"
  subnet_id     = var.subnet_id

  tags = {
    Name = "prod-app-server"
  }
}
