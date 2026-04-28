resource "aws_s3_bucket" "web" {
  bucket = var.bucket_name # Con esto creamos  el Bucket S3 y al poner va.bucketname estamos diciendole que llame en variables el nombre del bucket que pusimos
  tags   = var.project_tags
}


resource "aws_s3_bucket_website_configuration" "web_config" {
  bucket = aws_s3_bucket.web.id
  index_document { ## Aca llegamos a configurar el hosting estático
    suffix = "index.html"
  }
}


resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.web.id

  block_public_acls   = false
  block_public_policy = false # Aca le quitamos permisos para que sea publico a todas las personas 
  ignore_public_acls  = false
 restrict_public_buckets = false


}

resource "aws_s3_bucket_policy" "allow_public" {
  bucket     = aws_s3_bucket.web.id
  depends_on = [aws_s3_bucket_public_access_block.public_access]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "PublicReadGetObject"
      Effect    = "Allow" ## Aca ponemos la politica al bucket
      Principal = "*"
      Action    = "s3:GetObject" ## la acción está restringida únicamente a GetObject. Esto garantiza que el sitio sea público para los visitantes, pero que nadie pueda modificar o borrar la infraestructura
      Resource  = "${aws_s3_bucket.web.arn}/*"
    }]
  })
}

resource "aws_s3_object" "content" {
  bucket       = aws_s3_bucket.web.id # Aca se sube el archivo index.html usando una plantilla dinámica
  key          = "index.html"
  content_type = "text/html"


  content = templatefile("index.tftpl", {
    estudiante = var.project_tags["Owner"]
    fecha      = timestamp() # Aca usamos templatefile para inyectar datos en el HTML sin hardcoding y esto es para tambien que nos diga la hora 
  })

  tags = var.project_tags
}