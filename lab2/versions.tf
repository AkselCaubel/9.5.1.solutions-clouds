# =============================================================================
# versions.tf — Version de Terraform et providers du "root module"
# =============================================================================
#
# Le "root module" est le dossier dans lequel on lance `terraform apply`.
# C'est lui qui appelle notre module réutilisable (voir main.tf).
# =============================================================================

terraform {
  required_version = ">= 1.3"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}
