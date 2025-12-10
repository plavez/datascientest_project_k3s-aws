variable "region" {
  description = "AWS region"
  type        = string
  default     = "eu-west-3"
}

variable "ami_id" {
  description = "Ubuntu Server 24.04 AMI"
  type        = string
  default     = "ami-0ef9bcd5dfb57b968"
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where EC2 instances will run"
  type        = string
}

variable "sg_id" {
  description = "Security Group ID for EC2 instances"
  type        = string
}

variable "ssh_key" {
  description = "SSH key pair name"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.small"
}

variable "disk_size" {
  description = "Root EBS volume size in GB"
  type        = number
  default     = 20
}

# variable "associate_public_ip_master" {
#   description = "Assign public IP to EC2"
#   type        = bool
#   default     = true
# }
# variable "associate_public_ip_worker" {
#   description = "Assign public IP to EC2"
#   type        = bool
#   default     = false
# }

####

variable "k3s_version" {
  description = "Version of k3s to install"
  type        = string
  default     = "v1.30.0+k3s1"
}



variable "project_tag" {
  description = "Project tag for all resources"
  type        = string
  default     = "k3s-multicluster"
}


variable "cluster_token_dev" {
  description = "Shared k3s token for dev cluster"
  type        = string
}

variable "cluster_token_prod" {
  description = "Shared k3s token for prod cluster"
  type        = string
}
