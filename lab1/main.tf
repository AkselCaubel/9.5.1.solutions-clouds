# =============================================================================
# main.tf — Les ressources à créer
# =============================================================================
#
# Une "resource" est un objet que Terraform va créer, modifier ou supprimer.
# Syntaxe générale :
#
#   resource "<TYPE>" "<NOM_LOCAL>" {
#     argument = valeur
#   }
#
#   - <TYPE>       : le type d'objet, fourni par le provider (ici docker_*)
#   - <NOM_LOCAL>  : un nom libre, utilisé pour y faire référence ailleurs
#                    dans le code : <TYPE>.<NOM_LOCAL>.<attribut>
#
# Ici on crée 2 ressources :
#   1. l'image nginx (téléchargée depuis le Docker Hub)
#   2. le conteneur qui exécute cette image
# =============================================================================


# -----------------------------------------------------------------------------
# 1. L'image Docker nginx
# -----------------------------------------------------------------------------
# Équivalent de la commande :  docker pull nginx:latest
resource "docker_image" "nginx" {
  name = var.image_name

  # false = quand on fait `terraform destroy`, l'image est supprimée aussi.
  # Mettre true pour la conserver localement.
  keep_locally = false
}


# -----------------------------------------------------------------------------
# 2. Le conteneur nginx
# -----------------------------------------------------------------------------
# Équivalent de la commande :
#   docker run -d --name lab1-nginx -p 8000:80 nginx:latest
resource "docker_container" "nginx" {
  name = var.container_name

  # On référence l'image créée juste au-dessus.
  # Terraform comprend ainsi qu'il doit créer l'image AVANT le conteneur
  # (c'est la gestion automatique des dépendances).
  image = docker_image.nginx.image_id

  # Redémarre le conteneur automatiquement s'il plante
  # (sauf si on l'arrête volontairement).
  restart = "unless-stopped"

  # Ouverture des ports (mapping 80:8000) :
  #   - internal : port de nginx dans le conteneur  -> 80
  #   - external : port ouvert sur notre machine    -> 8000
  # Résultat : http://localhost:8000  ==>  nginx sur le port 80 du conteneur.
  ports {
    internal = var.internal_port
    external = var.external_port
  }
}
