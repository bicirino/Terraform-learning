resource "docker_image" "web" {
  name = "terraform-learning-web:4"

  build {
    context    = path.module
    dockerfile = "Dockerfile"
  }

  triggers = {
    dockerignore = filesha256("${path.module}/.dockerignore")
    dockerfile   = filesha256("${path.module}/Dockerfile")
    web_script   = filesha256("${path.module}/web.sh")
  }
}

resource "docker_container" "web" {
  name    = "terraform-learning-web-4"
  image   = docker_image.web.image_id
  restart = "unless-stopped"

  ports {
    internal = 80
    external = var.web_port
    ip       = "127.0.0.1"
  }
}
