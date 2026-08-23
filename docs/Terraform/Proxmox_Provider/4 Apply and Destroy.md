# Terraform Apply and Destroy

Running the full Terraform lifecycle — init, plan, apply, verify, destroy.

___

#### 1 - Initialise the project

	terraform init

Downloads the bpg/proxmox provider plugin and connects to the HCP backend. 

![](../../../Images/Terraform/Proxmox_Provider/11_init.png)

___

#### 2 - Preview changes

	terraform plan

Shows exactly what Terraform will create, modify, or destroy before touching anything.

![](../../../Images/Terraform/Proxmox_Provider/12_plan.png)

___

#### 3 - Apply

	terraform apply

Creates the resources defined in main.tf. Prompts for confirmation before proceeding. State is pushed to HCP Terraform after a successful apply.

![](../../../Images/Terraform/Proxmox_Provider/13_apply.png)

___

#### 5 - Destroy

	terraform destroy

Removes all resources Terraform knows about in the current state. Prompts for confirmation. State is updated on HCP after completion.

> [!warning]
> Terraform only destroys resources it has in state. Existing VMs not managed by Terraform are never touched.
