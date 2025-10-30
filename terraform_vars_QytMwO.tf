# Variáveis para entrada de usuário no Terraform

variable "instance_name" {
  description = "Nome da instância"
  type        = string
  default     = "minha-instancia"
}

variable "instance_type" {
  description = "Tipo da instância"
  type        = string
  default     = "t2.micro"
}

variable "region" {
  description = "Região AWS"
  type        = string
  default     = "us-east-1"
}

variable "ami_id" {
  description = "ID da imagem AMI"
  type        = string
  default     = "ami-0abcdef1234567890"
}

variable "key_name" {
  description = "Nome da chave SSH"
  type        = string
  default     = "meu-par-de-chaves"
}

variable "vpc_id" {
  description = "ID da VPC"
  type        = string
  default     = "vpc-12345678"
}

variable "subnet_id" {
  description = "ID da sub-rede"
  type        = string
  default     = "subnet-12345678"
}

variable "security_groups" {
  description = "Lista de grupos de segurança"
  type        = list(string)
  default     = ["sg-12345678"]
}

variable "tags" {
  description = "Tags para os recursos"
  type        = map(string)
  default = {
    Environment = "dev"
    Project     = "terraform-test"
    Owner       = "usuario"
  }
}