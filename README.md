# Homelab Infrastructure

> Self-hosted media internally, documentation, and monitoring stack running on Proxmox. I am slowly building this homelab as a way for me to develop the necessary skills to transition from an IT Support role into DevOps/SRE/Cloud Engineer.

![Linux](https://img.shields.io/badge/Linux-2C2C2A?style=flat&logo=linux&logoColor=FCC624)
![Proxmox](https://img.shields.io/badge/Proxmox-E57000?style=flat&logo=proxmox&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=flat&logo=terraform&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat&logo=docker&logoColor=white)
![OPNsense](https://img.shields.io/badge/OPNsense-D94F00?style=flat&logo=opnsense&logoColor=white)
![Tailscale](https://img.shields.io/badge/Tailscale-1A1A1A?style=flat&logo=tailscale&logoColor=white)


## About

This repo documents my homelab virtualized on Proxmox, with a Docker media stack, Active Directory lab, and a monitoring node. I work as an IT Support Technician (Intune, Entra ID, M365, Veeam, Hyper-V day to day) and use this lab to build skills in Linux administration, containerization, networking, and infrastructure as code with Terraform.

I'm mostly using my homelab to experiment with new tech or projects that I might have to do.


> [!NOTE]
> Notes here were originally written for myself in Obsidian to keep track of progress and also develop documentation skills. This repo is for anyone curious on how it's built.

## [Architecture](./diagrams/architecture.md)

![Homelab architecture diagram](Images/architecture.png)

**Hypervisor:** Proxmox VE, single node currently, second node planned
**Infrastructure provisioning:** Terraform with bpg/proxmox provider, remote state on HCP Terraform
**Remote access:** Tailscale
**Network:** dual-bridge design - `vmbr0` bridged to the physical LAN, `vmbr1` fully isolated (no physical uplink), routed through an OPNsense firewall VM for WAN/LAN segmentation practice

| VM  | OS                  | Role                                                            |
| --- | ------------------- | --------------------------------------------------------------- |
| 100 | Windows Server 2025 | AD DS, DNS, DHCP                                                |
| 101 | Ubuntu Server       | Docker host: media stack + Bookstack                            |
| 105 | Debian              | Docker host: monitoring (Prometheus/Grafana, Pi-hole) *planned* |
| 150 | OPNsense            | Firewall - isolated lab network, WAN/LAN segmentation practice  |
| 151 | UbuntuOS            | VM to manage **OPNsense** since it's in an isolated subnet      |


## [Services](./docs/services.md)

| Service     | Host  | Purpose                               |
| ----------- | ----- | ------------------------------------- |
| Jellyfin    | VM101 | Media server                          |
| Jellyseerr  | VM101 | Media request UI                      |
| Radarr      | VM101 | Movie management                      |
| Sonarr      | VM101 | Shows management                      |
| Bazarr      | VM101 | Subtitle management                   |
| Bookstack   | VM101 | Internal documentation wiki - For fun |

## Skills demonstrated

- **Virtualization**: VM provisioning, disk resizing/expansion, physical disk passthrough on Proxmox
- **Containerization**: Docker Compose, bind mounts, backup/restore methodology, container networking
- **Networking**: dual-bridge segmentation, DHCP/DNS via AD, Tailscale VPN, troubleshooting LAN & VPN service binding issues
- **Identity**: Active Directory Domain Services + DNS/DHCP lab environment
- **Linux fundamentals**: user/group management, sshd hardening, basic troubleshooting, package management, etc
- **Infrastructure as Code:** Terraform provider setup, HCP remote backend, VM lifecycle management on Proxmox
- **Firewall/network segmentation**: OPNsense deployment on an isolated bridge, WAN/LAN interface assignment, subnet conflict resolution
- **Systems migration**: full stack migration between hosts using a backup/restore strategy instead of full VM export
- **Documentation**: (this repo)

## Documentation index

- [`docs/linux/`](./docs/Linux) - Linux Administration
- [`docs/terraform/`](./docs/Terraform) - HCL basics, local provider, Proxmox provider setup, SSH auth, remote state with HCP Terraform
- [`docs/proxmox/`](./docs/proxmox) - VM creation, disk management, node updates
- [`docs/docker/`](./docs/docker) - Compose syntax, backup/restore, Tailscale access
- [`docs/networking/`](./docs/networking) - AD DS/DNS/DHCP setup
- [`docs/OPNsense/`](./docs/OPNsense) - OPNsense lab setup, firewall rules, DHCP/DNS configuration
- [`docs/services.md`](./docs/Services.md) - service catalog + request flow diagram

## A note on the data in this repo

All IPs, hostnames, and credentials shown here are placeholders or internal-only, sanitized for public sharing. No real infrastructure details are exposed.
