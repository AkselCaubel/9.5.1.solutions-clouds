# Lab 2 — Module Terraform paramétrable

Le code du lab 1 est transformé en **module réutilisable** qui crée N conteneurs.
Les paramètres sont : image, mémoire, mode privilégié, nombre de conteneurs et port de départ.

## Organisation

```
lab2/
├── terraform-docker-containers/   <- LE MODULE (c'est ce dossier qu'on publie sur GitHub)
│   ├── versions.tf                   provider requis (déclaré, pas configuré)
│   ├── variables.tf                  paramètres d'entrée
│   ├── main.tf                       image + conteneurs (avec count)
│   ├── outputs.tf                    valeurs renvoyées
│   └── README.md                     documentation du module
│
├── versions.tf          <- LE ROOT MODULE : là où on lance terraform
├── provider.tf             configuration du provider Docker
├── variables.tf            paramètres du déploiement
├── terraform.tfvars        valeurs choisies (3 conteneurs à partir du port 3000)
├── main.tf                 appel du module (source locale ou GitHub)
└── outputs.tf              affichage des URL
```

## Lancer le déploiement

```bash
cd lab2
terraform init       # télécharge le provider et relie le module
terraform plan       # aperçu : 1 image + 3 conteneurs
terraform apply      # création (répondre "yes")

curl http://localhost:3000   # lab2-nginx-1
curl http://localhost:3001   # lab2-nginx-2
curl http://localhost:3002   # lab2-nginx-3

terraform destroy    # suppression
```

Pour essayer d'autres valeurs, modifier `terraform.tfvars` ou passer `-var` :

```bash
terraform apply -var="container_count=5" -var="start_port=4000"
```

## Publier le module sur GitHub

1. Créer un dépôt vide sur GitHub, par exemple `terraform-docker-containers`.
2. Pousser le **contenu** du dossier du module à la racine du dépôt :

   ```bash
   cd lab2/terraform-docker-containers
   git init
   git add .
   git commit -m "Module Terraform : N conteneurs Docker"
   git branch -M main
   git remote add origin https://github.com/<utilisateur>/terraform-docker-containers.git
   git push -u origin main

   # (recommandé) créer un tag de version pour pouvoir la figer
   git tag v1.0.0
   git push origin v1.0.0
   ```

## Utiliser le module d'un camarade

Dans un nouveau dépôt, copier `versions.tf`, `provider.tf` et `main.tf`, puis changer
la `source` du module pour pointer vers le dépôt GitHub du camarade :

```hcl
module "nginx" {
  source = "github.com/<camarade>/terraform-docker-containers?ref=v1.0.0"

  container_count = 2
  start_port      = 5000
}
```

Ensuite `terraform init` télécharge le module depuis GitHub (dans `.terraform/modules/`),
puis on fait `terraform apply` comme d'habitude.
