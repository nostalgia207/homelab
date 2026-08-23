# SSH Key Setup for bpg/proxmox Provider

The bpg/proxmox Terraform provider requires SSH access to the Proxmox host for certain disk operations. This sets up key-based auth from the Ubuntu desktop to Proxmox.

___

#### 1 - Generate SSH key pair

	ssh-keygen -t ed25519

___

#### 2 - Copy public key to Proxmox host

	ssh-copy-id root@192.168.1.11

___

#### 3 - Load key into SSH agent

	ssh-add ~/.ssh/id_ed25519

The bpg/proxmox provider uses the SSH agent (not the key file directly) to authenticate. This command loads the private key into the agent's memory.

> [!warning]
> The SSH agent clears on reboot — run `ssh-add` again after each restart before running `terraform apply`.

Or you can automatically load ssh keys on boot but I haven't done that for now.
