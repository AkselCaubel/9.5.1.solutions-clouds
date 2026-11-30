# =============================================================================
# outputs.tf — Les informations affichées après le déploiement
# =============================================================================
#
# Les "outputs" sont affichés à la fin de `terraform apply`.
# On peut aussi les relire plus tard avec la commande : terraform output
# =============================================================================

output "container_name" {
  description = "Nom du conteneur créé"
  value       = docker_container.nginx.name
}

output "container_id" {
  description = "Identifiant Docker du conteneur"
  value       = docker_container.nginx.id
}

output "url" {
  description = "Adresse à ouvrir dans le navigateur pour joindre nginx"
  value       = "http://localhost:${var.external_port}"
}
