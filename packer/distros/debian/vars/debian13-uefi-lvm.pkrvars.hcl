# Debian 13, UEFI + LVM variant.
#   packer build -var-file=vars/debian13-uefi-lvm.pkrvars.hcl .
template_name  = "template-debian13-uefi-lvm"
os_label       = "Debian 13 UEFI LVM"
preseed_file   = "preseed-uefi-lvm.cfg"
clone_template = "Debian Bookworm 12"
iso_checksum = "b2be60c555e328b4fa5ebb2d0e5c7ee6bc3eb4250c4dcfd3f78b8d9aec596efdf9f14f10a898c280eb252d50bbac91ea0a2bba29736df0d4985d50d4c8d77519"
iso_url      = "https://cdimage.debian.org/cdimage/archive/13.5.0/amd64/iso-cd/debian-13.5.0-amd64-netinst.iso"
