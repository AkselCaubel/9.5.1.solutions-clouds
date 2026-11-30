# =============================================================================
# variables.tf — Les paramètres de notre configuration
# =============================================================================
#
# Les variables évitent d'écrire des valeurs "en dur" dans le code.
# Chaque variable a une valeur par défaut, mais on peut la surcharger :
#   - en ligne de commande :  terraform apply -var="external_port=9000"
#   - ou dans un fichier     :  terraform.tfvars
#
# Dans le code, on lit une variable avec la syntaxe : var.<nom>
# =============================================================================

variable "container_name" {
  description = "Nom donné au conteneur Docker"
  type        = string
  default     = "lab1-nginx"
}

variable "image_name" {
  description = "Image Docker officielle de nginx (nom:tag) sur le Docker Hub"
  type        = string
  default     = "nginx:latest"
}

variable "internal_port" {
  description = "Port sur lequel nginx écoute À L'INTÉRIEUR du conteneur"
  type        = number
  default     = 80
}

variable "external_port" {
  description = "Port exposé sur la machine hôte (celui qu'on ouvre dans le navigateur)"
  type        = number
  default     = 8000
}
