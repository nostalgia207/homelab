# Terraform Config Files

Three config files make up the Terraform project. All live in `~/Desktop/terraform-homelab/`.

___

## providers.tf

Declares the provider plugin and HCP backend.

![](../../../Images/Terraform/Proxmox_Provider/3_providers_tf.png)

___

## variables.tf

Declares the API token variable. No actual values here.

![](../../../Images/Terraform/Proxmox_Provider/4_variables_tf.png)

___

## terraform.tfvars

Holds the actual token value. Never committed to git.

What's blurred out is just the token, no other syntax needed.

![](../../../Images/Terraform/Proxmox_Provider/5_terraform_tfvars.png)

> [!warning]
> Add terraform.tfvars to .gitignore before pushing to any git repo. Also add `.terraform/` to avoid committing the downloaded provider binaries.

![](../../../Images/Terraform/Proxmox_Provider/6_gitignore_tfvars.png)

___

## main.tf

Defines the VM resource.

![](../../../Images/Terraform/Proxmox_Provider/7_main_tf_example.png)

