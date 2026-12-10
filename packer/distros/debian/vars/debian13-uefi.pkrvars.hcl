# Debian 13, UEFI variant.
#   packer build -var-file=vars/debian13-uefi.pkrvars.hcl .
template_name  = "template-debian13-uefi"
os_label       = "Debian 13 UEFI"
preseed_file   = "preseed-uefi.cfg"
clone_template = "Debian Bookworm 12"
iso_checksum = "ef04d0276850d70e4aaec0b55003628660e9631b26e35215a70ab3c8c707294a4b12731bc73c75a932902f703a7c278310ca99df28d6b36fb06d5618d8d0f678"
iso_url      = "https://cdimage.debian.org/cdimage/archive/13.7.0/amd64/iso-cd/debian-13.7.0-amd64-netinst.iso"
