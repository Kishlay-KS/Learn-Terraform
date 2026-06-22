output "website_url" {
  value       = "http://${module.frontend.public_ip}"
  description = "Click this URL to view your modular static webpage"
}