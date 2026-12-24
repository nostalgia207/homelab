# Test VM: proves that Terraform can create and destroy a VM on Proxmox
resource "proxmox_virtual_environment_vm" "debian_test1" {
  node_name = "pve-node-1"
  name      = "debian-terraform-test"
  vm_id     = 200

  disk {
    datastore_id = "local-lvm"
    file_id      = "local:iso/debian-13.3.0-amd64-netinst.iso"
    interface    = "scsi0"
    size         = 10
  }

  network_device {
    bridge = "vmbr0"
  }

  operating_system {
    type = "l26"
  }
}
