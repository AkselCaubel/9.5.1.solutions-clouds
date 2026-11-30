# =============================================================================
# variables.tf — Paramètres du root module
# =============================================================================
#
# On redéclare ici les paramètres pour pouvoir les changer sans toucher au
# code, via le fichier terraform.tfvars ou en ligne de commande :
#   terraform apply -var="container_count=5"
# Ils sont ensuite transmis au module dans main.tf.
# =============================================================================

variable "image" {
  description = "Image Docker à utiliser (nom:tag)"
  type        = string
  default     = "nginx:latest"
}

variable "container_count" {
  description = "Nombre de conteneurs à créer"
  type        = number
  default     = 3
}

variable "name_prefix" {
  description = "Préfixe des noms de conteneurs (<prefix>-1, <prefix>-2, ...)"
  type        = string
  default     = "lab2-nginx"
}

variable "memory" {
  description = "Mémoire maximale par conteneur, en Mo"
  type        = number
  default     = 256
}

variable "privileged" {
  description = "Lancer les conteneurs en mode privilégié (true/false)"
  type        = bool
  default     = false
}

variable "start_port" {
  description = "Premier port exposé sur l'hôte (puis +1 pour chaque conteneur)"
  type        = number
  default     = 3000
}
