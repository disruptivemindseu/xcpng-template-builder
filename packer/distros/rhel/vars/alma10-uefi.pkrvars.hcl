# AlmaLinux 10 UEFI
#   packer build -var-file=vars/alma10-uefi.pkrvars.hcl .
template_name  = "template-alma10-uefi"
os_label       = "AlmaLinux 10 UEFI"
ks_file        = "ks-uefi.cfg"
iso_name       = "AlmaLinux-10.1-x86_64-dvd.iso"
clone_template = "Red Hat Enterprise Linux 10"
