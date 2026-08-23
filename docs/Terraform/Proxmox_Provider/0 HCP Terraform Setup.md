# HCP Terraform Setup

Setting up HCP Terraform as a remote backend to store the Terraform state file. Execution runs locally.

HCP only stores and synchronises state.

___

#### 1 - Create HCP Terraform account

#### 2 - Create a new workspace

- Workflow type: CLI-Driven (runs locally, not triggered by git pushes)
- Workspace name: `ProxmoxVE-Homelab`
- Project: Default Project

#### 3 - Set execution mode to Local

In the workspace: Settings → General → Execution Mode → Local (custom)

> [!note]
> Local execution mode means plan and apply run on your machine. HCP only stores the state file. This is required for a local Proxmox homelab since HCP's servers cannot reach a private network.

#### 4 - Authenticate the local CLI with HCP

	terraform login

![](../../../Images/Terraform/Proxmox_Provider/9_HCP_token.png)

![](../../../Images/Terraform/Proxmox_Provider/10_HCP_token.png)

This opens a browser, generates a token, and stores it locally so the CLI can push/pull state to HCP.