output "s3_bucket" {
  value = aws_s3_bucket.data.bucket
}

output "glue_database" {
  value = aws_glue_catalog_database.raw.name
}

output "athena_workgroup" {
  value = aws_athena_workgroup.main.name
}