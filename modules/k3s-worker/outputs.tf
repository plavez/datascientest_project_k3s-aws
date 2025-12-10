output "public_ips" {
  value = aws_instance.worker[*].public_ip
}
