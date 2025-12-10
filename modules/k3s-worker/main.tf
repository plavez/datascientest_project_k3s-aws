resource "aws_instance" "worker" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.sg_id]
  key_name               = var.ssh_key

  associate_public_ip_address = true

  root_block_device {
    volume_size = var.disk_size
    volume_type = "gp3"
  }

  user_data = templatefile("${path.module}/cloud-init-worker.yaml", {
    K3S_VERSION = var.k3s_version
    # MASTER_IP   = var.master_ip
    MASTER_IP     = var.master_private_ip
    CLUSTER_TOKEN = var.cluster_token
  })

  tags = {
    Name        = "${var.name}-worker"
    Environment = var.environment
    Project     = var.project_tag
  }
}
