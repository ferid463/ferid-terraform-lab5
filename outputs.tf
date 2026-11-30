# Fayl 3 - Yaradılmış resursların ID-ləri
output "vpc_id" {
  value = aws_vpc.ferid_vpc.id
}

output "subnet_id" {
  value = aws_subnet.ferid_subnet.id
}

output "security_group_id" {
  value = aws_security_group.ferid_sg.id
}
