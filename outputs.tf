output "website_url" {
  description = "URL pública para acceder a la página web" ### Este bloque imprime en consola la dirección web final para probar el sitio
  value       = "http://${aws_s3_bucket_website_configuration.web_config.website_endpoint}"
}

output "bucket_arn" {
  description = "ARN del bucket creado"
  value       = aws_s3_bucket.web.arn # Proporciona ARN del bucket dentro de la infraestructura de AWS
}