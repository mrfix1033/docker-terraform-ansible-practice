variable "external_port" {
 type = number
 default = 9999
}

terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~>4.2.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "dat-practice" {
  name         = "dat-practice:latest"
  keep_locally = false
}

resource "docker_container" "dat-practice" {
  image = docker_image.dat-practice.image_id
  name  = "dat-practice"
  ports {
    internal = 5000
    external = var.external_port
  }
}
