# Lista de instancias definidas en HCL

variable "instancias" {
  description = "Lista de instancias a crear"
  type        = list(object({
    nombre      = string
    tipo        = string
    ambiente    = string
    ubicacion   = string
  }))
  default = [
    {
      nombre    = "instancia-01"
      tipo      = "t2.micro"
      ambiente  = "desarrollo"
      ubicacion = "us-east-1"
    },
    {
      nombre    = "instancia-02"
      tipo      = "t2.small"
      ambiente  = "produccion"
      ubicacion = "us-west-2"
    },
    {
      nombre    = "instancia-03"
      tipo      = "t3.medium"
      ambiente  = "testing"
      ubicacion = "eu-central-1"
    }
  ]
}