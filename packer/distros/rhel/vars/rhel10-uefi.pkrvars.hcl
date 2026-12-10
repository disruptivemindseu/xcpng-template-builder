# RHEL 10 UEFI
#   packer build -var-file=vars/rhel10-uefi.pkrvars.hcl .
template_name  = "template-rhel10-uefi"
os_label       = "RHEL 10 UEFI"
ks_file        = "ks-uefi.cfg"
iso_name       = "rhel-10.2-x86_64-dvd.iso"
clone_template = "Red Hat Enterprise Linux 10"
