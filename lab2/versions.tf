# =============================================================================
# versions.tf — Version de Terraform et providers du "root module"
# =============================================================================
#
# Le "root module" est le dossier dans lequel on lance `terraform apply`.
# C'est lui qui appelle notre module réutilisable (voir main.tf).
# =============================================================================

terraform {
  required_version = ">= 1.9" # 1.9 minimum : une validation y compare deux variables

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}
