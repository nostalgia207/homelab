# Homelab

A one-node Proxmox lab where I practice what I don't get to do at work: Linux, containers, network segmentation and infrastructure as code.

By day I'm a Senior IT Consultant at a managed service provider (Microsoft 365, Entra ID, Hyper-V, Veeam, firewalls). I'm working toward cloud engineering.

![Architecture](Images/architecture.png)

## What runs here

| VM | OS | Role |
| --- | --- | --- |
| 100 | Windows Server 2025 | Active Directory, DNS, DHCP |
| 101 | Ubuntu Server | Docker host: media server and BookStack wiki ([services](docs/services.md)) |
| 105 | Debian | Monitoring with Prometheus and Grafana (*planned*) |
| 150 | OPNsense | Firewall for an isolated lab network |
| 151 | Ubuntu Desktop | Management VM inside that isolated network |

**Network:** `vmbr0` is the normal LAN. `vmbr1` has no physical uplink, so anything on it has to go through OPNsense. **Remote access:** Tailscale.

## Start with these

- **[Terraform on Proxmox](terraform/)**: code that creates a VM, with remote state in HCP Terraform. [Setup notes](docs/Terraform/Proxmox_Provider)
- **[Isolated network with OPNsense](docs/OPNsense)**: installation, WAN/LAN setup, DHCP
- **[Backup and restore of the Docker stack](docs/docker/backup-restore.md)**: how I moved every service to a new VM, and the [backup script](scripts/docker_backup.sh)

## All notes

[Linux](docs/Linux) · [Docker](docs/docker) · [Proxmox](docs/proxmox) · [OPNsense](docs/OPNsense) · [Terraform](docs/Terraform) · [AD, DNS and DHCP](docs/networking)

## Next

- [ ] Prometheus and Grafana on VM 105
- [ ] A Terraform user in Proxmox with only the rights it needs, instead of root
- [ ] Second Proxmox node

The notes were written in Obsidian for my own use. Addresses are private lab addresses.
