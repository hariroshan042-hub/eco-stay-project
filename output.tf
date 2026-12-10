output "website_url" {
  value = "http://${aws_instance.ecostay.public_ip}"
}

