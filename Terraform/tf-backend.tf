terraform {
  required_version = "~> 1.13"
  required_providers {
    random = {
      version = "~> 3"
      source  = "hashicorp/random"
    }
    local = {
      version = "~> 2"
      source  = "hashicorp/local"
    }
    time = {
      version = "~> 0"
      source  = "hashicorp/time"
    }
    azurerm = {
      source = "hashicorp/azurerm"
      version = "~> 4"
    }
  }
  cloud {
    hostname = "app.eu.terraform.io" 
    organization = "sample-terraform-org"
  }
}
