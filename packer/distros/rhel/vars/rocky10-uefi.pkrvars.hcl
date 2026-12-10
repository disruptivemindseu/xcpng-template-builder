# Rocky Linux 10 UEFI
#   packer build -var-file=vars/rocky10-uefi.pkrvars.hcl .
template_name  = "template-rocky10-uefi"
os_label       = "Rocky Linux 10 UEFI"
ks_file        = "ks-uefi.cfg"
iso_name       = "Rocky-10.1-x86_64-dvd1.iso"
clone_template = "Red Hat Enterprise Linux 10"
