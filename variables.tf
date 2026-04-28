variable "aws_region" {
  description = "Región donde se va a desplegar" 
  type        = string
  default     = "us-east-1"  ## Ponemos la variable donde se desplegara 
}

variable "bucket_name" {
  description = "Bucket_julianparra -" # En esta variable puse el nombre de como quiero que se llame mi s3 para el sitio web que sera estatico 
  type        = string
  default     = "Bucket-julianParra-cloudnova-examen3" ## S3 requiere nombres únicos en todo el mundo.
}

variable "project_tags" {
  description = "Etiquetas para identificar costos y responsables"
  type        = map(string)
  default = {
    Environment = "dev"         ## Esto es para que la "empresa" en este caso el profe sepa que no es de produccion sino de desarrollo este despliegue
    Owner       = "JulianParra" ## Quien lo desplego
    Project     = "Betek"       ## Nombre del proyecto
  }
}