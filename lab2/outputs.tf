# =============================================================================
# outputs.tf — Ce qu'on affiche après `terraform apply`
# =============================================================================
#
# On relaie simplement les outputs du module : module.<nom>.<output>
# =============================================================================

output "container_names" {
  description = "Noms des conteneurs créés"
  value       = module.nginx.container_names
}

output "urls" {
  description = "URL de chaque conteneur"
  value       = module.nginx.urls
}
