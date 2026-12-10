# Debian 12, UEFI + LVM variant.
#   packer build -var-file=vars/debian12-uefi-lvm.pkrvars.hcl .
template_name  = "template-debian12-uefi-lvm"
os_label       = "Debian 12 UEFI LVM"
preseed_file   = "preseed-uefi-lvm.cfg"
clone_template = "Debian Bookworm 12"
iso_checksum = "23257fab924026eea247fe5318ca904c0ac51c19d3f3d5123b6ca31d0ac65eaf5f9a87b206873a16d04239dc1a78a3608acaccc529ab4a0f55e856379ba161e7"
iso_url      = "https://cdimage.debian.org/cdimage/archive/12.13.0/amd64/iso-cd/debian-12.13.0-amd64-netinst.iso"
