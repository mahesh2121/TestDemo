# ISSUE: Missing root account principal causes policy lockout, short deletion
# window (7 days), and no prevent_destroy protection!
resource "aws_kms_key" "this" {
  description             = "Production data encryption key"
  deletion_window_in_days = 7

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "AllowAppOnly"
      Effect    = "Allow"
      Principal = { AWS = var.app_role_arn }
      Action    = ["kms:Encrypt", "kms:Decrypt"]
      Resource  = "*"
    }]
  })
}
