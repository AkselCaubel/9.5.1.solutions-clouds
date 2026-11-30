# =============================================================================
# variables.tf — Les paramètres d'entrée du module
# =============================================================================
#
# Ce sont les "arguments" du module : celui qui l'utilise les renseigne dans
# son bloc `module "..." { ... }`. Une variable sans `default` est
# OBLIGATOIRE ; une variable avec `default` est facultative.
#
# Le bloc `validation` (facultatif) vérifie la valeur AVANT de créer quoi
# que ce soit (dès `terraform plan`), et affiche `error_message` si la
# `condition` est fausse. Une variable peut avoir plusieurs blocs validation.
#
# Fonctions utiles dans les conditions :
#   - regex(MOTIF, TEXTE)   : vérifie qu'un texte respecte un motif
#   - can(EXPRESSION)       : true si l'expression ne fait pas d'erreur
#                             (donc can(regex(...)) = "le texte correspond ?")
#   - floor(N)              : arrondi à l'entier inférieur (2.7 -> 2)
#   - contains(LISTE, X)    : true si X est dans la liste
# =============================================================================

# --- Image -------------------------------------------------------------------
variable "image" {
  description = "Image Docker à utiliser, au format nom:tag (ex : nginx:latest, nginx:1.27-alpine)"
  type        = string
  default     = "nginx:latest"

  validation {
    # Motif : un nom en minuscules (avec éventuellement / . _ -),
    # suivi OBLIGATOIREMENT de ":" et d'un tag (ex : latest, 1.27-alpine).
    condition     = can(regex("^[a-z0-9]+([._/-][a-z0-9]+)*:[A-Za-z0-9_][A-Za-z0-9_.-]{0,127}$", var.image))
    error_message = "image doit être au format nom:tag en minuscules, avec un tag explicite (ex : nginx:latest)."
  }
}

# --- Nombre de conteneurs et noms ---------------------------------------------
variable "container_count" {
  description = "Nombre de conteneurs à créer (entre 1 et 20)"
  type        = number
  default     = 1

  validation {
    # floor(x) == x  <=>  x n'a pas de partie décimale, donc c'est un entier.
    condition     = floor(var.container_count) == var.container_count
    error_message = "container_count doit être un nombre entier (pas de décimales)."
  }

  validation {
    condition     = var.container_count >= 1 && var.container_count <= 20
    error_message = "container_count doit être compris entre 1 et 20."
  }
}

variable "name_prefix" {
  description = "Préfixe des noms de conteneurs. Les noms générés seront <prefix>-1, <prefix>-2, ..."
  type        = string
  default     = "nginx"

  validation {
    # Le préfixe sert aussi de hostname : on se limite donc aux caractères
    # autorisés dans un hostname (lettres minuscules, chiffres, tirets),
    # sans commencer ni finir par un tiret, et 60 caractères maximum
    # (un hostname est limité à 63 caractères, on garde de la place pour "-20").
    condition     = can(regex("^[a-z0-9]([a-z0-9-]{0,58}[a-z0-9])?$", var.name_prefix))
    error_message = "name_prefix ne doit contenir que des minuscules, chiffres et tirets (pas au début ni à la fin), 60 caractères max."
  }
}

# --- Mémoire ------------------------------------------------------------------
variable "memory" {
  description = "Mémoire maximale allouée à CHAQUE conteneur, en Mo (entre 6 et 4096)"
  type        = number
  default     = 256

  validation {
    condition     = floor(var.memory) == var.memory
    error_message = "memory doit être un nombre entier de Mo."
  }

  validation {
    # Docker refuse une limite inférieure à 6 Mo ; 4 Go est un plafond
    # raisonnable pour un nginx sur un poste de TP.
    condition     = var.memory >= 6 && var.memory <= 4096
    error_message = "memory doit être compris entre 6 et 4096 (Mo)."
  }
}

# --- Mode privilégié ----------------------------------------------------------
# Le type `bool` suffit comme validation : Terraform refuse déjà
# toute autre valeur que true / false.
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

  validation {
    condition     = floor(var.internal_port) == var.internal_port && var.internal_port >= 1 && var.internal_port <= 65535
    error_message = "internal_port doit être un entier entre 1 et 65535."
  }
}

variable "start_port" {
  description = "Premier port exposé sur l'hôte. Le conteneur 1 utilise start_port, le 2 start_port+1, etc."
  type        = number
  default     = 3000

  validation {
    condition     = floor(var.start_port) == var.start_port
    error_message = "start_port doit être un nombre entier."
  }

  validation {
    # Les ports < 1024 sont "privilégiés" sous Linux : on les évite.
    condition     = var.start_port >= 1024
    error_message = "start_port doit être supérieur ou égal à 1024 (les ports inférieurs sont réservés au système)."
  }

  validation {
    # Validation qui utilise UNE AUTRE variable (possible depuis Terraform 1.9) :
    # le DERNIER conteneur utilisera start_port + container_count - 1,
    # qui ne doit pas dépasser 65535 (le plus grand numéro de port).
    condition     = var.start_port + var.container_count - 1 <= 65535
    error_message = "start_port + container_count - 1 dépasse 65535 : le dernier conteneur n'aurait pas de port valide."
  }
}

# --- Page d'accueil (bonus) ---------------------------------------------------
variable "show_hostname_page" {
  description = "true = remplace la page d'accueil par une page affichant le hostname du conteneur"
  type        = bool
  default     = true
}

variable "index_html_path" {
  description = "Chemin, DANS le conteneur, de la page d'accueil à remplacer (valeur pour l'image officielle nginx)"
  type        = string
  default     = "/usr/share/nginx/html/index.html"

  validation {
    condition     = startswith(var.index_html_path, "/")
    error_message = "index_html_path doit être un chemin absolu (commençant par /)."
  }
}
