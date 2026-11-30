# =============================================================================
# provider.tf — Configuration du provider Docker
# =============================================================================
#
# Le provider est configuré ICI (dans le root module) et non dans le module :
# le module en hérite automatiquement.
# =============================================================================

provider "docker" {
  host = "unix:///var/run/docker.sock"
}
