provider "aws" {
  region = var.region
}


# dev: master
module "dev-master" {
  source      = "./modules/k3s-master"
  name        = "dev-k3s"
  environment = "dev"

  instance_type              = var.instance_type
  subnet_id                  = var.subnet_id
  sg_id                      = var.sg_id
  ssh_key                    = var.ssh_key
  disk_size                  = var.disk_size
  ami_id                     = var.ami_id
  k3s_version                = var.k3s_version
  project_tag                = var.project_tag
  associate_public_ip_master = true

  cluster_token = var.cluster_token_dev
}


# dev: 2 worker-ноды
module "dev-workers" {
  count       = 2
  source      = "./modules/k3s-worker"
  name        = "dev-k3s"
  environment = "dev"

  instance_type              = var.instance_type
  subnet_id                  = var.subnet_id
  sg_id                      = var.sg_id
  ssh_key                    = var.ssh_key
  disk_size                  = var.disk_size
  ami_id                     = var.ami_id
  k3s_version                = var.k3s_version
  project_tag                = var.project_tag
  associate_public_ip_worker = false

  # master_ip     = module.dev-master.master_private_ip
  master_private_ip = module.dev-master.master_private_ip
  cluster_token     = var.cluster_token_dev
}

# prod: master
module "prod-master" {
  source      = "./modules/k3s-master"
  name        = "prod-k3s"
  environment = "prod"

  instance_type              = var.instance_type
  subnet_id                  = var.subnet_id
  sg_id                      = var.sg_id
  ssh_key                    = var.ssh_key
  disk_size                  = var.disk_size
  ami_id                     = var.ami_id
  k3s_version                = var.k3s_version
  project_tag                = var.project_tag
  associate_public_ip_master = true

  cluster_token = var.cluster_token_prod
}

# prod: 2 worker-ноды
module "prod-workers" {
  count       = 2
  source      = "./modules/k3s-worker"
  name        = "prod-k3s"
  environment = "prod"

  instance_type              = var.instance_type
  subnet_id                  = var.subnet_id
  sg_id                      = var.sg_id
  ssh_key                    = var.ssh_key
  disk_size                  = var.disk_size
  ami_id                     = var.ami_id
  k3s_version                = var.k3s_version
  project_tag                = var.project_tag
  associate_public_ip_worker = false

  # master_ip     = module.prod-master.master_private_ip
  master_private_ip = module.prod-master.master_private_ip
  cluster_token     = var.cluster_token_prod
}
