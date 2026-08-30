terraform {
 required_providers {
  docker = {
   source = "kreuzwerker/docker"
   version = "~>4.2.0"
  }
 }
}

provider "docker" {}

resource "docker_image" "dat-practice" {
 name = "dat-practice:latest"
 keep_locally = false
}

resource "docker_container" "dat-practice" {
 image = docker_image.dat-practice.image_id
 name = "tutorial"
 ports {
  internal = 5000
  external = 9999
 }
}
