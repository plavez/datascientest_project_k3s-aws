variable "name" {
  description = "Name of k3s node"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "ami_id" {
  description = "Ubuntu 24.04 AMI"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID"
  type        = string
}

variable "sg_id" {
  description = "Security Group ID"
  type        = string
}

variable "ssh_key" {
  description = "SSH key name"
  type        = string
}

variable "k3s_version" {
  description = "Version of k3s to install"
  type        = string
}

variable "environment" {
  description = "environment"
  type        = string
}

variable "disk_size" {
  description = "Size of Disk"
  type        = number
}

# variable "associate_public_ip_master" {
#   description = "Public IP"
#   type        = bool
# }
variable "associate_public_ip_worker" {
  description = "Public IP"
  type        = bool
}

variable "project_tag" {
  description = "Project Tag"
  type        = string
}

# variable "master_ip" {
#   description = "Private IP address of the master node"
#   type        = string
# }

variable "cluster_token" {
  description = "Shared k3s token for this cluster"
  type        = string
}

variable "master_private_ip" {
  type = string
}
