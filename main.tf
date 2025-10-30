# Define a variable for the public IP
variable "public_ip" {
  description = "The public IP address"
  type        = string
  default     = "1.2.3.4"  # Default value for demonstration
}

# Define output for the public IP
output "public_ip_address" {
  description = "The public IP address"
  value       = var.public_ip
  sensitive   = false
}