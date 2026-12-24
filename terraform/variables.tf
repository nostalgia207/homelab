variable "proxmox_endpoint" {
  description = "Proxmox address, for example https://pve.example.lan:8006/"
  type        = string
}

variable "proxmox_api_token" {
  description = "Proxmox API token"
  type        = string
  sensitive   = true
}
