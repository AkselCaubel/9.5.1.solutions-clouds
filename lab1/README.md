# Lab 1 — Conteneur nginx avec Terraform et Docker

Ce dossier crée un conteneur **nginx** (image officielle) sur le moteur Docker local
avec Terraform et le provider [`kreuzwerker/docker`](https://registry.terraform.io/providers/kreuzwerker/docker).
Le port **80** du conteneur est publié sur le port **8000** de la machine.

## Organisation des fichiers

| Fichier        | Rôle                                                              |
|----------------|-------------------------------------------------------------------|
| `versions.tf`  | Version de Terraform requise et provider à télécharger            |
| `provider.tf`  | Comment se connecter au moteur Docker local                       |
| `variables.tf` | Paramètres modifiables (nom, image, ports)                        |
| `main.tf`      | Les ressources créées : l'image nginx et le conteneur             |
| `outputs.tf`   | Informations affichées à la fin (URL, id du conteneur...)         |

> Terraform lit **tous** les fichiers `.tf` du dossier comme un seul ensemble :
> le découpage en plusieurs fichiers sert seulement à la lisibilité.

## Prérequis

- Terraform installé (`terraform version`)
- Docker installé et démarré (`docker ps` doit fonctionner sans erreur)

## Utilisation pas à pas

```bash
cd lab1

# 1. Télécharger le provider Docker (à faire une seule fois)
terraform init

# 2. (optionnel) Vérifier la syntaxe et le formatage
terraform fmt
terraform validate

# 3. Voir ce que Terraform VA faire, sans rien modifier
terraform plan

# 4. Appliquer : crée l'image et le conteneur (répondre "yes")
terraform apply

# 5. Tester : nginx répond sur le port 8000
curl http://localhost:8000
#   ou ouvrir http://localhost:8000 dans un navigateur

# 6. Tout supprimer quand on a fini (répondre "yes")
terraform destroy
```

## Changer un paramètre

Sans toucher au code, on peut surcharger une variable :

```bash
terraform apply -var="external_port=9000"
```

## Fichiers générés (à ne pas modifier à la main)

- `.terraform/` : le provider téléchargé par `terraform init`
- `.terraform.lock.hcl` : la version exacte du provider utilisée
- `terraform.tfstate` : l'**état**, c'est-à-dire ce que Terraform a créé. Il s'en sert
  pour savoir quoi modifier ou supprimer lors des prochaines commandes.
