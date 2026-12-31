module "rgs" {
  source = "../../modules/rg"
  rgs    = var.rgs
}

module "vnets" {
  source     = "../../modules/vnet"
  vnets      = var.vnets
  depends_on = [module.rgs]
}

module "pip" {
  source     = "../../modules/pip"
  pip        = var.pip
  depends_on = [module.rgs]
}

module "nsg" {
  source     = "../../modules/nsg"
  nsgs       = var.nsgs
  depends_on = [module.rgs]
}

module "nic" {
  source     = "../../modules/nic"
  nic        = var.nic
  depends_on = [module.rgs, module.vnets]
}

module "nsg_association" {
  source           = "../../modules/nsg_association"
  nsg_associations = var.nsg_associations
  depends_on       = [module.nic, module.nsg]
}

module "vms" {
  source     = "../../modules/vm"
  vms        = var.vms
  depends_on = [module.nic, module.nsg_association]
}
