# Proxmox API Token

Creating an API token on Proxmox so Terraform can authenticate and manage resources via the Proxmox API.

___

#### 1 - Create the token in the Proxmox UI

![](../../../Images/Terraform/Proxmox_Provider/1_Create_an_api.png)

![](../../../Images/Terraform/Proxmox_Provider/2_Create_an_api.png)

- User: `root@pam`
- Token ID: `terraform`
- Privilege Separation: unchecked (keeps permissions simple)

> [!warning]
> Copy the token since it's only shown once.

#### 2 - Store in terraform.tfvars

The token is referenced as a variable in Terraform config, never hardcoded. See `2 Terraform Config Files.md` for the full setup.
