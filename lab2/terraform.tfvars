# =============================================================================
# terraform.tfvars — Les valeurs choisies pour CE déploiement
# =============================================================================
#
# Terraform lit ce fichier automatiquement. Il remplace les valeurs par
# défaut de variables.tf. Modifiez les valeurs ici puis relancez
# `terraform apply` pour voir Terraform ajouter/supprimer des conteneurs.
# =============================================================================

image              = "nginx:latest"
container_count    = 3
name_prefix        = "lab2-nginx"
memory             = 256 # en Mo
privileged         = false
start_port         = 3000 # => ports 3000, 3001, 3002
show_hostname_page = true # bonus : hostname sur la page d'accueil
