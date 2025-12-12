# Criação de um Droplet simples + cloud-init para instalar Docker e Docker Compose
resource "digitalocean_droplet" "server" {
  name   = var.droplet_name
  region = var.region
  size   = var.droplet_size
  image  = "ubuntu-22-04-x64"

  # Fingerprint da chave SSH cadastrada na DigitalOcean
  ssh_keys = [var.ssh_key_fingerprint]

  # Script de inicialização (cloud-init)
  user_data = <<-EOF
    #cloud-config
    package_update: true
    packages:
      - docker.io
      - curl

    runcmd:
      - systemctl enable docker
      - systemctl start docker
      - curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
      - chmod +x /usr/local/bin/docker-compose
      - ln -s /usr/local/bin/docker-compose /usr/bin/docker-compose || true

  EOF

  tags = ["multicontainer", "docker"]
}
