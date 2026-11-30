# =============================================================================
# main.tf — Les ressources créées par le module
# =============================================================================
#
# Par rapport au lab 1, la nouveauté est le méta-argument `count` :
# il permet de créer PLUSIEURS exemplaires d'une même ressource.
#
#   count = 3   ==>   Terraform crée 3 conteneurs, numérotés 0, 1 et 2.
#
# Dans le bloc, `count.index` vaut le numéro de l'exemplaire en cours
# (0 pour le premier, 1 pour le second, ...). On s'en sert pour générer
# un nom et un port différents pour chaque conteneur.
# =============================================================================


# -----------------------------------------------------------------------------
# 1. L'image Docker (téléchargée une seule fois, partagée par tous les conteneurs)
# -----------------------------------------------------------------------------
resource "docker_image" "this" {
  name         = var.image
  keep_locally = false
}


# -----------------------------------------------------------------------------
# 2. Les conteneurs (autant que var.container_count)
# -----------------------------------------------------------------------------
resource "docker_container" "this" {
  count = var.container_count

  # Nom généré : count.index commence à 0, donc on ajoute 1
  # pour obtenir nginx-1, nginx-2, nginx-3, ...
  name = "${var.name_prefix}-${count.index + 1}"

  image   = docker_image.this.image_id
  restart = "unless-stopped"

  # Limite mémoire en Mo (équivalent de `docker run --memory 256m`).
  memory = var.memory

  # Mode privilégié ou non (équivalent de `docker run --privileged`).
  privileged = var.privileged

  # Port : le conteneur n°0 reçoit start_port, le n°1 start_port + 1, etc.
  #   start_port = 3000  ==>  3000, 3001, 3002, ...
  ports {
    internal = var.internal_port
    external = var.start_port + count.index
  }
}
