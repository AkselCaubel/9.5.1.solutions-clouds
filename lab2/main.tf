# =============================================================================
# main.tf — Appel du module
# =============================================================================
#
# Un bloc `module` "appelle" un module, comme on appelle une fonction :
#   - `source` dit OÙ trouver le code du module ;
#   - les autres lignes sont les valeurs données à ses variables.
#
# Après avoir changé `source`, il faut relancer `terraform init` pour que
# Terraform télécharge (ou relie) le module.
# =============================================================================

module "nginx" {
  # --- Où trouver le module ? ------------------------------------------------
  # Option 1 (actif) : dossier local, pratique pendant le développement.
  source = "./terraform-docker-containers"

  # Option 2 : depuis GitHub, une fois le module poussé sur un dépôt.
  # Remplacer <utilisateur>/<depot> ; `?ref=` fige une version (tag ou branche).
  # source = "github.com/<utilisateur>/<depot>?ref=v1.0.0"
  #
  # Si le module est dans un sous-dossier du dépôt, on utilise `//` :
  # source = "github.com/<utilisateur>/<depot>//terraform-docker-containers?ref=main"

  # --- Valeurs transmises aux variables du module ---------------------------
  image           = var.image
  container_count = var.container_count
  name_prefix     = var.name_prefix
  memory          = var.memory
  privileged      = var.privileged
  start_port      = var.start_port
}
