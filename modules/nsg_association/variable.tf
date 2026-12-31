variable "nsg_associations" {
  type = map(object({
    resource_group_name         = string
    nic_name                    = string
    network_security_group_name = string
  }))
}
