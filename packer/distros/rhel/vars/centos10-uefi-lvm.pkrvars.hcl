# CentOS 10 UEFI LVM
#   packer build -var-file=vars/centos10-uefi-lvm.pkrvars.hcl .
template_name  = "template-centos10-uefi-lvm"
os_label       = "CentOS 10 UEFI LVM"
ks_file        = "ks-uefi-lvm.cfg"
iso_name       = "CentOS-Stream-10-latest-x86_64-dvd1.iso"
clone_template = "Red Hat Enterprise Linux 10"
