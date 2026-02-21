output "instance_id" {
  value = aws_instance.ms_webserver1.id
}

output "private_ip" {
  value = aws_instance.ms_webserver1.private_ip
}

output "public_ip" {
  value = aws_instance.ms_webserver1.public_ip
}