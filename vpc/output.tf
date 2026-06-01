output "vpc_name" {
  description = "This is the eks cluster vpc name in which eks will be created"
  value       = aws_vpc.main
}
output "public_subnets" {
  description = "This subnets describes the range of public subnets"
  value       = aws_subnet.public_subnet
}
output "private_subnets" {
  description = "This subnets describes the range of private subnets"
  value       = aws_subnet.private_subnet
}
# output "availability_zones" {
#   description = "This is the availability zones in which eks cluster will be created"
#   value = concat(aws_subnet.public_subnet[*].availability_zone, aws_subnet.private_subnet[*].availability_zone)
# }
output "vpc_id" {
  description = "This is the vpc id in which eks cluster will be created"
  value       = aws_vpc.main.id
}
output "public_route_table_id" {
  description = "This is the public route table id in which eks cluster will be created"
  value       = aws_route_table.public_route_table.id
}
output "private_route_table_id" {
  description = "This is the private route table id in which eks cluster will be created"
  value       = aws_route_table.private_route_table.id
}
output "internet_gateway_id" {
  description = "This is the internet gateway id in which eks cluster will be created"
  value       = aws_internet_gateway.main.id
}
