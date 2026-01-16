variable "gitea_url" {
  description = "The base URL of the Gitea instance."
  type        = string
  default     = "http://localhost:3000/"
}

variable "gitea_token" {
  description = "The personal access token for Gitea authentication."
  type        = string
}

variable "gitea_username" {
  description = "The username for Gitea authentication (if not using token)."
  type        = string
  default     = "test_admin"
}

variable "gitea_repository_name" {
  description = "The name of the Gitea repository to create."
  type        = string
  default     = "terraform-docker-exam"
}

variable "gitea_repository_private" {
  description = "Whether the Gitea repository should be private."
  type        = bool
  default     = true
}

variable "gitea_repository_branch_protection" {
  description = "Whether to enable branch protection on the main branch."
  type        = string
  default     = "main"
}

variable "branch_protection_block_merge_on_outdated_branch" {
  description = "Whether to block merges on outdated branches."
  type        = bool
  default     = true
}

variable "branch_protection_enable_push" {
  description = "Whether to enable push protection."
  type        = bool
  default     = true
}

variable "docker_provider_host" {
  description = "The Docker host to connect to."
  type        = string
  default     = "unix:///var/run/docker.sock"

}

variable "docker_network_name" {
  description = "The name of the Docker network."
  type        = string
  default     = "exam-network"
}
variable "nginx_image" {
  description = "The Docker image for the Nginx container."
  type        = string
  default     = "nginx:1.27.4"
}

variable "nginx_container_name" {
  description = "The name of the Nginx Docker container."
  type        = string
  default     = "exam-web-server"
}

variable "nginx_internal_port" {
  description = "The internal port for the Nginx container."
  type        = number
  default     = 80
}

variable "nginx_external_port" {
  description = "The external port for the Nginx container."
  type        = number
  default     = 8080
}

variable "curl_container_name" {
  description = "The name of the CURL Docker container."
  type        = string
  default     = "exam-health-checker"
}

variable "curl_image" {
  description = "The Docker image for the CURL container."
  type        = string
  default     = "nginx:1.27.4"
}