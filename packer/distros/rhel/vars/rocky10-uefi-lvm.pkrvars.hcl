# Rocky Linux 10 UEFI LVM
#   packer build -var-file=vars/rocky10-uefi-lvm.pkrvars.hcl .
template_name  = "template-rocky10-uefi-lvm"
os_label       = "Rocky Linux 10 UEFI LVM"
ks_file        = "ks-uefi-lvm.cfg"
iso_name       = "Rocky-10.1-x86_64-dvd1.iso"
clone_template = "Red Hat Enterprise Linux 10"
