module "network" {
  source = "./modules/network"

  vpc_cidr   = var.vpc_cidr    # can also be a root variable
  public_subnets_cidr = var.public_subnets_cidr
  public_subnet_names = var.public_subnet_names
  aws_internet_gateway_route_cidr = var.aws_internet_gateway_route_cidr
  alb_security_group_id = module.security.alb_security_group_id

}

module "compute" {
  source = "./modules/compute"

  subnet_ids             = module.network.public_subnet_ids
  security_group_ids    = [module.security.web_sg_id]
  instance_type         = var.instance_type
  key_name              = var.key_name
}

module "security" {
  source = "./modules/security"

  ssh_allowed_cidrs = var.ssh_allowed_cidrs
  aws_vpc_id = module.network.aws_vpc_id

}

resource "aws_lb_target_group_attachment" "web" {
  count            = length(module.compute.instance_ids)
  target_group_arn = module.network.target_group_arn
  target_id        = module.compute.instance_ids[count.index]
  port             = 80
}
