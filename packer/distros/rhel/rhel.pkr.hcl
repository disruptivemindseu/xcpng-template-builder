packer {
  required_plugins {
    xenserver = {
      version = ">= 0.11.4"
      source  = "github.com/vatesfr/xenserver"
    }
  }
}

variable "remote_host" {
  type        = string
  description = "The ip or fqdn of your XenServer. This will be pulled from the env var 'PKR_VAR_remote_host'"
  sensitive   = true
  default     = null
}

variable "remote_username" {
  type        = string
  description = "The username used to interact with your XenServer. This will be pulled from the env var 'PKR_VAR_remote_username'"
  sensitive   = true
  default     = null
}

variable "remote_password" {
  type        = string
  description = "The password used to interact with your XenServer. This will be pulled from the env var 'PKR_VAR_remote_password'"
  sensitive   = true
  default     = null
}

variable "sr_iso_name" {
  type        = string
  description = "The name of the SR packer will use to store the installation ISO. This will be pulled from the env var 'PKR_VAR_sr_iso_name'"
  default     = null
}

variable "sr_name" {
  type        = string
  description = "The name of the SR packer will use to create the VM. This will be pulled from the env var 'PKR_VAR_sr_name'"
  default     = null
}

variable "network_names" {
  type        = list(string)
  description = "The names of the networks to attach to the VM. This will be pulled from the env var 'PKR_VAR_network_names'"
  default     = ["Network associated with eth0"]
}

variable "vm_name" {
  type        = string
  description = "The name of the VM to create. This will be pulled from the env var 'PKR_VAR_vm_name'"
  default     = null
}

variable "vm_description" {
  type        = string
  description = "The description of the VM to create. This will be pulled from the env var 'PKR_VAR_vm_description'"
  default     = null
}

variable "template_name" {
  type        = string
  description = "Base name of the template, e.g. 'template-rhel10-uefi'. Also passed to the installer as its hostname. Set by the -var-file of the chosen variant."
}

variable "os_label" {
  type        = string
  description = "Human readable OS and variant, e.g. 'RHEL 10 UEFI'. Used in the VM description. Set by the -var-file of the chosen variant."
}

variable "iso_name" {
  type        = string
  description = "Name of the DVD ISO already present in the ISO SR, e.g. 'rhel-10.2-x86_64-dvd.iso'. Set by the -var-file of the chosen variant."
}

variable "clone_template" {
  type        = string
  description = "Name of the XCP-ng template the VM is cloned from. Set by the -var-file of the chosen variant."
}

variable "ks_file" {
  type        = string
  description = "The kickstart file, relative to the http directory. Set by the -var-file of the chosen variant."
}

variable "airgapped" {
  type        = bool
  description = "When true the kickstart is attached as a CD (inst.ks=cdrom:) instead of being served over HTTP, so the VM needs no route back to the Packer host."
  default     = false
}

variable "firmware" {
  type        = string
  description = "The VM firmware, 'uefi' or 'bios'."
  default     = "uefi"
}

variable "ssh_password" {
  type        = string
  description = "The password of the 'template' user. Must match the password set in the kickstart files. Deliberately not sensitive: the value is the word 'template', and Packer would redact every occurrence of it in the build log."
  default     = "template"
}

variable "disk_name" {
  type        = string
  description = "The name of the disk to create for the VM. Defaults to <template_name>_disk1. This will be pulled from the env var 'PKR_VAR_disk_name'"
  default     = null
}

variable "vm_tags" {
  type        = list(string)
  description = "The tags to apply to the VM. This will be pulled from the env var 'PKR_VAR_vm_tags'"
  default     = ["packer", "template"]
}

locals {
  timestamp      = regex_replace(timestamp(), "[- TZ:]", "")
  buildtime      = formatdate("YYYY.MM.DD", timestamp())
  vm_name        = coalesce(var.vm_name, "${var.template_name}_${local.timestamp}")
  vm_description = coalesce(var.vm_description, "[Template] ${var.os_label} built on ${local.buildtime} by Packer")
  disk_name      = coalesce(var.disk_name, "${var.template_name}_disk1")
  ks_url         = var.airgapped ? "cdrom:/${var.ks_file}" : "http://{{.HTTPIP}}:{{.HTTPPort}}/${var.ks_file}"
}

source "xenserver-iso" "template" {
  iso_name     = var.iso_name

  sr_iso_name    = var.sr_iso_name
  sr_name        = var.sr_name
  tools_iso_name = ""

  remote_host     = var.remote_host
  remote_password = var.remote_password
  remote_username = var.remote_username

  http_directory = "${path.root}/http"
  ip_getter      = "tools"

  boot_wait = "15s"

  boot_command = [
    "c",
    "linuxefi /images/pxeboot/vmlinuz inst.ks=${local.ks_url} hostname=${var.template_name} ",
    "<enter>",
    "initrdefi /images/pxeboot/initrd.img ",
    "<enter>",
    "boot",
    "<enter>"
  ]

  cd_files        = var.airgapped ? ["${path.root}/http/${var.ks_file}"] : []

  clone_template  = var.clone_template
  vm_name         = local.vm_name
  vm_description  = local.vm_description
  vcpus_max       = 2
  vcpus_atstartup = 2
  vm_memory       = 4096
  disk_size       = 32768
  disk_name       = local.disk_name
  network_names   = var.network_names
  vm_tags         = var.vm_tags
  firmware        = var.firmware

  ssh_username           = "template"
  ssh_password           = var.ssh_password
  ssh_wait_timeout       = "60000s"
  ssh_handshake_attempts = 10000

  output_directory     = "export"
  keep_vm              = "on_success"
  skip_set_template    = false
  format               = "none"
  export_network_names = ["Pool-wide network associated with eth0"]
}

build {
  sources = ["xenserver-iso.template"]
}
