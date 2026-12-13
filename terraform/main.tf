terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.9"
    }
  }
}

resource "local_file" "bookbazaar_infrastructure" {
  filename = "${path.module}/infrastructure.txt"

  content = <<-EOT
  Project: BookBazaar
  Infrastructure: Local deployment environment
  Web Server: Nginx
  Database: MariaDB
  Provisioned using: Terraform
  EOT
}
