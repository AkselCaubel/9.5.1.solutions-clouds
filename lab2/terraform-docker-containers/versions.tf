# =============================================================================
# versions.tf — Providers requis PAR LE MODULE
# =============================================================================
#
# Un "module" Terraform est simplement un dossier de fichiers .tf qu'on peut
# réutiliser ailleurs, un peu comme une fonction qu'on appelle avec des
# paramètres (les variables) et qui renvoie des résultats (les outputs).
#
# Bonne pratique : un module DÉCLARE les providers dont il a besoin
# (ci-dessous), mais ne les CONFIGURE PAS (pas de bloc `provider "docker" {}`).
# C'est le code qui appelle le module (le "root module") qui configure le
# provider, par exemple pour dire à quel moteur Docker se connecter.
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
