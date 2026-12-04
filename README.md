# Homelab DevOps

Projet personnel mené en parallèle de mon BTS SIO SISR pour atteindre un niveau Bac+3 DevOps.
L'objectif : construire pas à pas une chaîne DevOps complète, entièrement en machines virtuelles et décrite en code.

## Objectifs

- Infrastructure as Code : Ansible et OpenTofu
- Intégration et déploiement continus avec GitHub Actions
- Conteneurs avec Docker, puis orchestration avec Kubernetes (k3s)
- Supervision avec Prometheus et Grafana

## Environnement

- Poste de travail : VM Ubuntu Desktop 26.04 LTS sous VirtualBox, sans serveur physique
- Machines de test : conteneurs système Incus (à la place de Vagrant, la virtualisation imbriquée n'étant pas disponible)
- Application fil rouge : API Python FastAPI d'inventaire de matériel

## Structure du dépôt

| Dossier | Contenu |
|---|---|
| `scripts/` | `bootstrap.sh` (installation idempotente des outils), `healthcheck.sh` (contrôles système avec code retour), `backup.sh` (sauvegarde de `/etc` avec vérification SHA-256 et rotation) |
| `app/` | API FastAPI d'inventaire (`/health`, `/equipements`) et ses tests pytest |
| `incus/` | Configuration d'Incus par preseed et correctif sysctl AppArmor pour Ubuntu 26.04 |
| `ansible/` | Inventaire, playbooks `base.yml` (paquets, utilisateur `deploy`) et `deploy.yml` (API en service systemd), `site.yml`, script `rebuild.sh` |
| `tofu/` | Configuration OpenTofu : conteneurs Incus créés de façon déclarative (provider `lxc/incus`) |

## Utilisation

Reconstruire entièrement le conteneur `app1` et redéployer l'API en une commande :

```bash
cd ansible
./rebuild.sh
```

Créer ou détruire les conteneurs décrits avec OpenTofu :

```bash
cd tofu
tofu init
tofu plan
tofu apply
tofu destroy
```

## Avancement

- [x] Phase 0 : environnement de travail, Git, clé SSH et dépôt
- [x] Phase 1 : fondations (scripts d'automatisation, API v1 testée, Incus configuré en code)
- [ ] Phase 2 : Infrastructure as Code (en cours)
  - [x] Ansible : configuration d'`app1` et déploiement de l'API, idempotence vérifiée
  - [x] `rebuild.sh` : destruction et reconstruction complète d'`app1` en une commande
  - [x] OpenTofu : premier conteneur `tofu-test` créé, détruit et recréé
  - [ ] OpenTofu crée `app1`, puis Ansible le configure, en une seule commande
- [ ] Phase 3 : conteneurs et CI/CD
- [ ] Phase 4 : observabilité
- [ ] Phase 5 : Kubernetes et GitOps

## Auteur

Evan, étudiant en BTS SIO SISR à Grenoble. Portfolio : [github.com/EvanBienvenu](https://github.com/EvanBienvenu)
