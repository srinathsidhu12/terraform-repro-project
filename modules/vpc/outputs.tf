output "vpc_id" {
  value = aws_vpc.sample_vpc.id
}

output "subnet_id" {
  value = aws_subnet.public.id
}

