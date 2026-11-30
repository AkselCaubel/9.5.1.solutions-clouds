# =============================================================================
# outputs.tf — Les valeurs renvoyées par le module
# =============================================================================
#
# Le code qui appelle le module peut lire ces valeurs avec :
#   module.<nom_du_module>.<nom_de_l_output>
#
# L'expression `[for c in LISTE : ...]` construit une nouvelle liste
# à partir de la liste des conteneurs (comme une boucle).
# =============================================================================

output "container_names" {
  description = "Noms des conteneurs créés"
  value       = docker_container.this[*].name
}

output "container_ids" {
  description = "Identifiants Docker des conteneurs créés"
  value       = docker_container.this[*].id
}

output "urls" {
  description = "Association nom du conteneur => URL pour le joindre"
  value = {
    for c in docker_container.this :
    c.name => "http://localhost:${c.ports[0].external}"
  }
}
