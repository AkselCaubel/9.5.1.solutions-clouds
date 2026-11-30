# =============================================================================
# variables.tf — Paramètres du root module (+ validation des tfvars)
# =============================================================================
#
# On redéclare ici les paramètres pour pouvoir les changer sans toucher au
# code, via le fichier terraform.tfvars ou en ligne de commande :
#   terraform apply -var="container_count=5"
# Ils sont ensuite transmis au module dans main.tf.
#
# VALIDATION DES TFVARS
# ---------------------
# Les valeurs de terraform.tfvars sont vérifiées par les blocs `validation`
# ci-dessous, dès `terraform plan`, AVANT toute création. En cas d'erreur,
# Terraform indique la variable fautive et affiche `error_message`.
#
# Le module contient les mêmes règles : il reste ainsi protégé quand un
# camarade l'utilise directement depuis GitHub, sans passer par ce fichier.
#
# Rappel des fonctions utilisées :
#   - can(regex(MOTIF, TEXTE)) : true si TEXTE respecte le MOTIF
#   - floor(N) == N            : true si N est un entier (pas de décimales)
# =============================================================================

variable "image" {
  description = "Image Docker à utiliser (nom:tag)"
  type        = string
  default     = "nginx:latest"

  validation {
    condition     = can(regex("^[a-z0-9]+([._/-][a-z0-9]+)*:[A-Za-z0-9_][A-Za-z0-9_.-]{0,127}$", var.image))
    error_message = "image doit être au format nom:tag en minuscules, avec un tag explicite (ex : nginx:latest)."
  }
}

variable "container_count" {
  description = "Nombre de conteneurs à créer (entre 1 et 20)"
  type        = number
  default     = 3

  validation {
    condition     = floor(var.container_count) == var.container_count
    error_message = "container_count doit être un nombre entier (pas de décimales)."
  }

  validation {
    condition     = var.container_count >= 1 && var.container_count <= 20
    error_message = "container_count doit être compris entre 1 et 20."
  }
}

variable "name_prefix" {
  description = "Préfixe des noms de conteneurs (<prefix>-1, <prefix>-2, ...), utilisé aussi comme hostname"
  type        = string
  default     = "lab2-nginx"

  validation {
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,58}[a-z0-9])?$", var.name_prefix))
    error_message = "name_prefix ne doit contenir que des minuscules, chiffres et tirets (pas au début ni à la fin), 60 caractères max."
  }
}

variable "memory" {
  description = "Mémoire maximale par conteneur, en Mo (entre 6 et 4096)"
  type        = number
  default     = 256

  validation {
    condition     = floor(var.memory) == var.memory && var.memory >= 6 && var.memory <= 4096
    error_message = "memory doit être un nombre entier de Mo compris entre 6 et 4096."
  }
}

# Le type bool suffit : Terraform refuse tout autre chose que true / false.
variable "privileged" {
  description = "Lancer les conteneurs en mode privilégié (true/false)"
  type        = bool
  default     = false
}

variable "start_port" {
  description = "Premier port exposé sur l'hôte (puis +1 pour chaque conteneur)"
  type        = number
  default     = 3000

  validation {
    condition     = floor(var.start_port) == var.start_port && var.start_port >= 1024
    error_message = "start_port doit être un entier supérieur ou égal à 1024."
  }

  validation {
    # Compare deux variables : le port du dernier conteneur doit rester valide.
    condition     = var.start_port + var.container_count - 1 <= 65535
    error_message = "start_port + container_count - 1 dépasse 65535 : le dernier conteneur n'aurait pas de port valide."
  }
}

variable "show_hostname_page" {
  description = "Afficher le hostname du conteneur sur la page d'accueil nginx (true/false)"
  type        = bool
  default     = true
}
