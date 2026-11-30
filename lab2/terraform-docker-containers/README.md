# terraform-docker-containers

Module Terraform qui crée **N conteneurs Docker** à partir d'une même image,
avec le provider [`kreuzwerker/docker`](https://registry.terraform.io/providers/kreuzwerker/docker).
Chaque conteneur reçoit un nom et un port qui lui sont propres.

## Paramètres (variables)

| Variable          | Type   | Défaut         | Description                                                    |
|-------------------|--------|----------------|----------------------------------------------------------------|
| `image`           | string | `nginx:latest` | Image Docker à utiliser                                        |
| `container_count` | number | `1`            | Nombre de conteneurs à créer                                   |
| `name_prefix`     | string | `nginx`        | Préfixe des noms : `<prefix>-1`, `<prefix>-2`, ...             |
| `memory`          | number | `256`          | Mémoire maximale par conteneur, en Mo                          |
| `privileged`      | bool   | `false`        | Lancer les conteneurs en mode privilégié                       |
| `internal_port`   | number | `80`           | Port écouté dans le conteneur                                  |
| `start_port`      | number | `3000`         | Premier port sur l'hôte : 3000, puis 3001, 3002, ...           |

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
