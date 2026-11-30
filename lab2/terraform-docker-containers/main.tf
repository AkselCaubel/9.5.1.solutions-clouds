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
#
# Note sur le nom "this" : c'est le nom LOCAL de la ressource (on aurait pu
# écrire "nginx" ou "web"). Quand un module ne crée qu'une ressource d'un
# type donné, la convention est de l'appeler "this".
# =============================================================================


# -----------------------------------------------------------------------------
# 0. Valeurs calculées (locals)
# -----------------------------------------------------------------------------
# Un bloc `locals` définit des valeurs intermédiaires, réutilisables dans le
# fichier avec la syntaxe local.<nom>. Cela évite de répéter un calcul.
locals {
  # Liste des noms : ["nginx-1", "nginx-2", ...]
  # range(3) donne [0, 1, 2] ; on ajoute 1 pour commencer à 1.
  container_names = [for i in range(var.container_count) : "${var.name_prefix}-${i + 1}"]
}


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

  # Nom du conteneur, pris dans la liste calculée plus haut.
  name = local.container_names[count.index]

  # Hostname = nom de la machine VU DE L'INTÉRIEUR du conteneur
  # (ce que renvoie la commande `hostname` dans le conteneur).
  # Par défaut Docker utilise un identifiant aléatoire (ex : 5c18ad2e07a0) ;
  # on le fixe ici pour le connaître à l'avance et l'afficher dans la page.
  hostname = local.container_names[count.index]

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

  # --- Page d'accueil personnalisée (BONUS) ---------------------------------
  # Le bloc `dynamic` crée le bloc `upload` seulement si show_hostname_page
  # vaut true (liste à 1 élément => 1 bloc ; liste vide => aucun bloc).
  #
  # `upload` copie un fichier dans le conteneur au moment de sa création.
  # On remplace la page par défaut de nginx par notre modèle, rempli par
  # templatefile() avec les valeurs propres à CE conteneur.
  dynamic "upload" {
    for_each = var.show_hostname_page ? [1] : []

    content {
      file = var.index_html_path
      content = templatefile("${path.module}/index.html.tftpl", {
        hostname = local.container_names[count.index]
        image    = var.image
        port     = var.start_port + count.index
      })
    }
  }
}
