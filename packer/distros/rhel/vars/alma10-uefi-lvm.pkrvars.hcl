# AlmaLinux 10 UEFI LVM
#   packer build -var-file=vars/alma10-uefi-lvm.pkrvars.hcl .
template_name  = "template-alma10-uefi-lvm"
os_label       = "AlmaLinux 10 UEFI LVM"
ks_file        = "ks-uefi-lvm.cfg"
iso_name       = "AlmaLinux-10.1-x86_64-dvd.iso"
clone_template = "Red Hat Enterprise Linux 10"
