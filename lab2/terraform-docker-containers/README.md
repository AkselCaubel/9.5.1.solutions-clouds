# terraform-docker-containers

Module Terraform qui crée **N conteneurs Docker** à partir d'une même image,
avec le provider [`kreuzwerker/docker`](https://registry.terraform.io/providers/kreuzwerker/docker).
Chaque conteneur reçoit un nom et un port qui lui sont propres.

## Paramètres (variables)

| Variable             | Type   | Défaut         | Description                                                 | Validation                                 |
|----------------------|--------|----------------|-------------------------------------------------------------|--------------------------------------------|
| `image`              | string | `nginx:latest` | Image Docker à utiliser                                     | format `nom:tag`, minuscules               |
| `container_count`    | number | `1`            | Nombre de conteneurs à créer                                | entier, de 1 à 20                          |
| `name_prefix`        | string | `nginx`        | Préfixe des noms et hostnames : `<prefix>-1`, `<prefix>-2`… | minuscules/chiffres/tirets, 60 car. max    |
| `memory`             | number | `256`          | Mémoire maximale par conteneur, en Mo                       | entier, de 6 à 4096                        |
| `privileged`         | bool   | `false`        | Lancer les conteneurs en mode privilégié                    | `true` / `false`                           |
| `internal_port`      | number | `80`           | Port écouté dans le conteneur                               | entier, de 1 à 65535                       |
| `start_port`         | number | `3000`         | Premier port sur l'hôte : 3000, puis 3001, 3002, ...        | entier ≥ 1024, dernier port ≤ 65535        |
| `show_hostname_page` | bool   | `true`         | Page d'accueil affichant le hostname du conteneur           | `true` / `false`                           |
| `index_html_path`    | string | `/usr/share/nginx/html/index.html` | Page remplacée dans le conteneur        | chemin absolu                              |

Les valeurs invalides sont refusées dès `terraform plan`, avant toute création.

## Page d'accueil avec le hostname (bonus)

Chaque conteneur reçoit un hostname égal à son nom (`hostname` dans `main.tf`).
Le modèle `index.html.tftpl` est rempli par `templatefile()` puis copié dans le
conteneur à sa création (bloc `upload`). La page affiche donc
« Hostname du conteneur : nginx-1 », « nginx-2 », etc.

## Sorties (outputs)

| Output            | Description                                |
|-------------------|--------------------------------------------|
| `container_names` | Liste des noms des conteneurs              |
| `container_ids`   | Liste des identifiants Docker              |
| `urls`            | Association nom du conteneur => URL        |

## Utilisation

Le module ne configure pas le provider : c'est le code appelant qui le fait.

```hcl
provider "docker" {
  host = "unix:///var/run/docker.sock"
}

module "web" {
  # Depuis GitHub (remplacer <utilisateur>/<depot>, et ?ref= pour figer une version)
  source = "github.com/<utilisateur>/<depot>?ref=v1.0.0"

  image           = "nginx:latest"
  container_count = 3
  memory          = 256
  privileged      = false
  start_port      = 3000
}

output "urls" {
  value = module.web.urls
}
```

Résultat : `nginx-1` sur http://localhost:3000, `nginx-2` sur :3001, `nginx-3` sur :3002.
