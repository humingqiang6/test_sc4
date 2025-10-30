# Lista de instancias definidas en HCL
variable "instances" {
  description = "Lista de instancias"
  type        = list(object({
    name         = string
    instance_type = string
    tags         = map(string)
  }))
  default = [
    {
      name          = "web-server-1"
      instance_type = "t2.micro"
      tags = {
        Environment = "dev"
        Project     = "web-app"
      }
    },
    {
      name          = "web-server-2"
      instance_type = "t2.small"
      tags = {
        Environment = "dev"
        Project     = "web-app"
      }
    },
    {
      name          = "db-server-1"
      instance_type = "t3.medium"
      tags = {
        Environment = "prod"
        Project     = "database"
      }
    }
  ]
}