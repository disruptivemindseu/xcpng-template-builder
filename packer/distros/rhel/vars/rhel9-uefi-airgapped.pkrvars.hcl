# RHEL 9 UEFI airgapped
#   packer build -var-file=vars/rhel9-uefi-airgapped.pkrvars.hcl .
template_name  = "template-rhel9-uefi"
os_label       = "RHEL 9 UEFI airgapped"
ks_file        = "ks-uefi-airgapped.cfg"
iso_name       = "rhel-9.7-x86_64-dvd.iso"
clone_template = "Red Hat Enterprise Linux 9"
firmware       = "uefi"
airgapped      = true
network_names  = ["MGMT"]
