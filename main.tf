terraform {
  required_providers {
    gitea = {
      source  = "go-gitea/gitea"
      version = "0.7.0"
    }
    docker = {
      source  = "kreuzwerker/docker"
      version = "2.12.2"
    }
  }
}

# Configure the Gitea provider
provider "gitea" {
  base_url = var.gitea_url   # optionally use GITEA_BASE_URL env var
  token    = var.gitea_token # optionally use GITEA_TOKEN env var
}

# Create a Gitea repository
resource "gitea_repository" "terraform_docker_exam" {
  username = var.gitea_username
  name     = var.gitea_repository_name
  private  = var.gitea_repository_private
}

# Protect the main branch of the repository
resource "gitea_repository_branch_protection" "terraform_docker_exam_main_protection" {
  name      = gitea_repository.terraform_docker_exam.name
  rule_name = var.gitea_repository_branch_protection
  username  = var.gitea_username

  block_merge_on_outdated_branch = var.branch_protection_block_merge_on_outdated_branch
  enable_push                    = var.branch_protection_enable_push
  push_whitelist_users           = [var.gitea_username]
}

# Configure the Docker provider
provider "docker" {
  host = var.docker_provider_host
}

# Pulls the image
resource "docker_image" "nginx" {
  name = var.nginx_image
}

# Create a network
resource "docker_network" "exam_network" {
  name = var.docker_network_name
}

# Create a container
resource "docker_container" "nginx_container" {
  depends_on = [docker_network.exam_network]
  image      = docker_image.nginx.name
  name       = var.nginx_container_name

  networks_advanced {
    name = docker_network.exam_network.name
  }

  ports {
    internal = var.nginx_internal_port
    external = var.nginx_external_port
  }

  labels {
    label = "project"
    value = "devops-exam"
  }

  labels {
    label = "environment"
    value = "development"
  }

  labels {
    label = "managed-by"
    value = "terraform"
  }
}

# Pulls the image
resource "docker_image" "curl" {
  name = var.curl_image
}

# Create a container
resource "docker_container" "curl_container" {
  depends_on = [docker_container.nginx_container]
  image      = docker_image.curl.name
  name       = var.curl_container_name

  networks_advanced {
    name = docker_network.exam_network.name
  }

  command = ["sh", "-c", "while true; do curl -sf http://exam-web-server:80 || echo 'Health check failed'; sleep 30; done"]

  labels {
    label = "project"
    value = "devops-exam"
  }

  labels {
    label = "environment"
    value = "development"
  }

  labels {
    label = "managed-by"
    value = "terraform"
  }
}