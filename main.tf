terraform {
  required_version = ">= 1.0"

  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

provider "null" {}

provider "random" {}

resource "null_resource" "hello_world" {
  provisioner "local-exec" {
    command = "echo 'Hello, World from Terraform!'"
  }
}

# Using the Random provider from Terraform Registry
resource "random_pet" "server_name" {
  length    = 3
  separator = "-"
}

resource "random_string" "session_id" {
  length  = 16
  special = false
  upper   = true
  lower   = true
  numeric = true
}

resource "random_uuid" "request_id" {}

output "greeting" {
  value       = "Hello, World!"
  description = "A simple greeting from Terraform"
}

output "message" {
  value       = "Terraform has been successfully initialized and applied!"
  description = "Success message"
}

output "random_server_name" {
  value       = "Generated server name: ${random_pet.server_name.id}"
  description = "Randomly generated server name using Random provider"
}

output "random_session_id" {
  value       = "Session ID: ${random_string.session_id.result}"
  description = "Randomly generated session ID"
}

output "random_request_id" {
  value       = "Request UUID: ${random_uuid.request_id.result}"
  description = "Randomly generated UUID"
}
