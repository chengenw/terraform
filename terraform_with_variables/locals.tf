locals {
  prefix = var.project
}

locals {
  gcs_bucket_name = "${local.prefix}-terraform-bucket_v"
}