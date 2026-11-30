# =============================================================================
# provider.tf — Configuration du provider Docker
# =============================================================================
#
# Une fois le provider déclaré (voir versions.tf), on le configure :
# on lui indique COMMENT se connecter au moteur Docker.
#
# Sous Linux, le moteur Docker local écoute sur un "socket" Unix :
#   /var/run/docker.sock
# C'est ce même socket qu'utilise la commande `docker` en ligne de commande.
# =============================================================================

provider "docker" {
  host = "unix:///var/run/docker.sock"
}
