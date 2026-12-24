terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.100" # 0.100 or any newer 0.x version
    }
  }

  cloud {
    organization = "nostalgia207-homelab"
    workspaces {
      name = "ProxmoxVE-Homelab"
    }
  }
}

provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  insecure  = true # Proxmox uses a self-signed certificate in this lab

  ssh {
    agent    = true
    username = "root" # the provider needs SSH for some disk operations
  }
}
