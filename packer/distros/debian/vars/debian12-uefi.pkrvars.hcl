# Debian 12, UEFI variant.
#   packer build -var-file=vars/debian12-uefi.pkrvars.hcl .
template_name  = "template-debian12-uefi"
os_label       = "Debian 12 UEFI"
preseed_file   = "preseed-uefi.cfg"
clone_template = "Debian Bookworm 12"
iso_checksum = "418540edffccff0254dc6c517ce45d1a9b5913107253cea39d6cdec0ff9c7ae47dcba985437991535b476523b12030aba0cc9c21db9e23b1cf2c998aaeea60e5"
iso_url      = "https://cdimage.debian.org/cdimage/archive/12.15.0/amd64/iso-cd/debian-12.15.0-amd64-netinst.iso"
