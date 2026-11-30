# =============================================================================
# variables.tf — Les paramètres d'entrée du module
# =============================================================================
#
# Ce sont les "arguments" du module : celui qui l'utilise les renseigne dans
# son bloc `module "..." { ... }`. Une variable sans `default` est
# OBLIGATOIRE ; une variable avec `default` est facultative.
#
# Le bloc `validation` (facultatif) vérifie la valeur AVANT de créer quoi
# que ce soit, et affiche un message clair si elle est incorrecte.
# =============================================================================

# --- Image -------------------------------------------------------------------
variable "image" {
  description = "Image Docker à utiliser, au format nom:tag (ex : nginx:latest)"
  type        = string
  default     = "nginx:latest"
}

# --- Nombre de conteneurs et noms ---------------------------------------------
variable "container_count" {
  description = "Nombre de conteneurs à créer"
  type        = number
  default     = 1

  validation {
    condition     = var.container_count >= 1 && floor(var.container_count) == var.container_count
    error_message = "container_count doit être un entier supérieur ou égal à 1."
  }
}

variable "name_prefix" {
  description = "Préfixe des noms de conteneurs. Les noms générés seront <prefix>-1, <prefix>-2, ..."
  type        = string
  default     = "nginx"
}

# --- Mémoire ------------------------------------------------------------------
variable "memory" {
  description = "Mémoire maximale allouée à CHAQUE conteneur, en Mo (ex : 256)"
  type        = number
  default     = 256

  validation {
    # Docker refuse une limite mémoire inférieure à 6 Mo.
    condition     = var.memory >= 6
    error_message = "memory doit être d'au moins 6 (Mo)."
  }
}

# --- Mode privilégié ----------------------------------------------------------
variable "privileged" {
  description = "true = conteneur en mode privilégié (accès étendu à la machine hôte). À éviter sauf besoin précis."
  type        = bool
  default     = false
}

# --- Ports --------------------------------------------------------------------
variable "internal_port" {
  description = "Port écouté par l'application À L'INTÉRIEUR du conteneur (80 pour nginx)"
  type        = number
  default     = 80
}

variable "start_port" {
  description = "Premier port exposé sur l'hôte. Le conteneur 1 utilise start_port, le 2 start_port+1, etc."
  type        = number
  default     = 3000

  validation {
    condition     = var.start_port >= 1 && var.start_port <= 65535
    error_message = "start_port doit être compris entre 1 et 65535."
  }
}
