# CentOS 10 UEFI
#   packer build -var-file=vars/centos10-uefi.pkrvars.hcl .
template_name  = "template-centos10-uefi"
os_label       = "CentOS 10 UEFI"
ks_file        = "ks-uefi.cfg"
iso_name       = "CentOS-Stream-10-latest-x86_64-dvd1.iso"
clone_template = "Red Hat Enterprise Linux 10"
