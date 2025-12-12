output "server_ip" {
  description = "IP público da Droplet criada"
  value       = digitalocean_droplet.server.ipv4_address
}
