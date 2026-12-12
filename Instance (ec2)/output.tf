# Old outputs (single EC2 instance)

# output public_ip {
#     value = aws_instance.my_instance.public_ip
# }

# output private_ip {
#     value = aws_instance.my_instance.private_ip
# }

# output public_dns {
#     value = aws_instance.my_instance.public_dns
# }


# New outputs (multiple EC2 instances)

output "public_ip" {
  value = [
    for instance in aws_instance.my_instance : instance.public_ip
  ]
}

output "private_ip" {
  value = [
    for instance in aws_instance.my_instance : instance.private_ip
  ]
}

output "public_dns" {
  value = [
    for instance in aws_instance.my_instance : instance.public_dns
  ]
}
