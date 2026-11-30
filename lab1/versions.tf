# =============================================================================
# versions.tf — Déclaration des versions et des "providers"
# =============================================================================
#
# Terraform ne sait rien faire tout seul : il s'appuie sur des "providers"
# (des plugins) qui savent parler à une plateforme précise (AWS, Azure,
# Docker, ...). Ici on utilise le provider Docker maintenu par "kreuzwerker".
#
# Ce bloc dit à Terraform :
#   - quelle version minimale de Terraform est requise ;
#   - quels providers télécharger lors de la commande `terraform init`.
# =============================================================================

terraform {
  # Version minimale de Terraform nécessaire pour exécuter ce code.
  required_version = ">= 1.0"

  required_providers {
    # "docker" est le nom local qu'on donne au provider dans notre code.
    docker = {
      # Adresse du provider sur le registre officiel Terraform
      # (https://registry.terraform.io/providers/kreuzwerker/docker).
      source = "kreuzwerker/docker"

      # "~> 3.0" = n'importe quelle version 3.x (mais pas 4.0),
      # pour éviter qu'une mise à jour majeure casse notre code.
      version = "~> 3.0"
    }
  }
}
