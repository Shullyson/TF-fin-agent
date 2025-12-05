# System variables, don't touch !!
locals {
  release = "LocalDebug.Version-x"

  # Azure
  location = var.location
}

# Input Variables
variable "environment" { type = string }
variable "location" { type = string }
variable "location_id" { type = string }
variable "project" {}
