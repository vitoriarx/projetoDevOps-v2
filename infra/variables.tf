variable "droplet_name" {
  description = "Nome do Droplet"
  type        = string
}

variable "region" {
  description = "Região da DigitalOcean"
  type        = string
}

variable "droplet_size" {
  description = "Tamanho do Droplet"
  type        = string
}

variable "ssh_key_fingerprint" {
  description = "Fingerprint da chave SSH usada para acessar o droplet"
  type        = string
}

variable "do_token" {
  description = "Token de acesso da DigitalOcean"
  type        = string
  
}
