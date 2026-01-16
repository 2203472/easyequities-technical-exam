# Output the repository html URL
output "repository_html_url" {
  value = gitea_repository.terraform_docker_exam.html_url
}

# Output the repository clone URL
output "repository_clone_url" {
  value = gitea_repository.terraform_docker_exam.clone_url
}

# Output the nginx container ID
output "nginx_container_id" {
  value = docker_container.nginx_container.id
}

# Output the health check container ID
output "health_check_container_id" {
  value = docker_container.curl_container.id
}

# Output the docker network ID
output "docker_network_id" {
  value = docker_network.exam_network.id
}