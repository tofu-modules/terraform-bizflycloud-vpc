resource "bizflycloud_vpc_network" "this" {
  count = var.create ? 1 : 0

  name        = var.name
  description = var.description
  cidr        = var.cidr
  is_default  = var.is_default
}

data "bizflycloud_vpc_network" "this" {
  cidr = var.cidr

  depends_on = [bizflycloud_vpc_network.this]
}

locals {
  vpc_id   = try(bizflycloud_vpc_network.this[0].id, data.bizflycloud_vpc_network.this.id)
  vpc_name = try(bizflycloud_vpc_network.this[0].name, data.bizflycloud_vpc_network.this.name)
  vpc_cidr = try(bizflycloud_vpc_network.this[0].cidr, data.bizflycloud_vpc_network.this.cidr)
}

resource "bizflycloud_internet_gateway" "this" {
  count          = var.create_igw ? 1 : 0
  name           = "${local.vpc_name}-igw"
  description    = "The internet gateway for ${local.vpc_name}"
  vpc_network_id = local.vpc_id
}
