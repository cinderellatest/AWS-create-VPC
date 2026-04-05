module "create_VPCs" {
  source = "./modules/create_vpc"
  for_each = local.create_VPCs

  vpc_name = each.value.name
  cidr = each.value.cidr
  region = each.value.region
}

module "create_subnets" {
  source = "./modules/create_subnets"
  for_each = local.create_subnets

  name = each.value.name
  cidr = each.value.cidr
  az   = each.value.az

  vpc_id = module.create_VPCs[each.value.vpc_key].vpc_id
}