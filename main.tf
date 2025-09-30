terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock" # Linux ve Mac için
  # host = "npipe:////./pipe/docker_engine" # Windows için
}


resource "docker_network" "custom_network" {
  name = "my_custom_network"
}


resource "docker_volume" "nginx_volume" {
  name = "nginx_data"
}

resource "docker_container" "nginx" {
  image = "nginx:latest"
  name  = "nginx-container"

  env = [
    "NGINX_HOST=localhost",
    "NGINX_PORT=8080"
  ]

  ports {
    internal = 80
    external = 8080
  }

  restart = "always"

  networks_advanced {
    name = docker_network.custom_network.name
  }

  volumes {
    volume_name    = docker_volume.nginx_volume.name
    container_path = "/usr/share/nginx/html"
  }
}
