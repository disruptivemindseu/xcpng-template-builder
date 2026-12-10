# RHEL 10 UEFI LVM
#   packer build -var-file=vars/rhel10-uefi-lvm.pkrvars.hcl .
template_name  = "template-rhel10-uefi-lvm"
os_label       = "RHEL 10 UEFI LVM"
ks_file        = "ks-uefi-lvm.cfg"
iso_name       = "rhel-10.2-x86_64-dvd.iso"
clone_template = "Red Hat Enterprise Linux 10"
