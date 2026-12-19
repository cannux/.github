# Security Policy

*[Français plus bas](#politique-de-sécurité)*

Cannux exists to be trustworthy, so we take security reports seriously. This policy applies to every repository in the [Cannux organization](https://github.com/cannux) unless a repository has its own `SECURITY.md`.

## Supported versions

Cannux has no releases yet. Until the first release, this policy covers the code, build process and infrastructure in our repositories. A table of supported versions will be added here once releases begin.

## Reporting a vulnerability

**Please do not report security vulnerabilities through public issues, discussions or pull requests.**

Report privately in one of these ways:

1. **GitHub private vulnerability reporting (preferred):** open the **Security** tab of the affected repository and choose **Report a vulnerability**.
2. **Email:** [security@cannux.ca](mailto:security@cannux.ca), with "SECURITY" in the subject line.

Please include as much of the following as you can:

- the repository, package and version or commit affected
- a description of the issue and its impact
- steps to reproduce it, or a proof of concept
- any suggested fix

This includes anything that could introduce **outside control or hidden behaviour**, such as unexpected network connections, hardcoded endpoints, suspicious build scripts, or differences between release tarballs and upstream source. Finding these is the core purpose of the Cannux audit.

## What to expect

Cannux is a small, volunteer-run project. We aim to:

- acknowledge your report within **5 business days**
- give you an initial assessment within **10 business days**
- keep you informed as we work on a fix

## Coordinated disclosure

We ask that you give us **90 days** to fix the issue before disclosing it publicly, and we will work with you on the timing. Once a fix is available, the finding is recorded in the public [audit ledger](https://github.com/cannux/cannux-audit), and we will credit you unless you prefer to remain anonymous.

## Issues in Debian or upstream software

Cannux is based on Debian. If the vulnerability is in a Debian package rather than in Cannux's own changes, please also report it to the Debian Security Team at [team@security.debian.org](mailto:team@security.debian.org), or to the upstream project. Tell us when you do, so we can coordinate.

## Safe harbour

We will not pursue or support legal action against anyone who researches and reports a vulnerability in good faith under this policy, as long as they avoid harming users, accessing other people's data, or disrupting our services.

---

# Politique de sécurité

Cannux existe pour être digne de confiance : nous prenons donc les signalements de sécurité au sérieux. Cette politique s'applique à tous les dépôts de l'[organisation Cannux](https://github.com/cannux), sauf si un dépôt a son propre fichier `SECURITY.md`.

## Versions prises en charge

Cannux n'a encore publié aucune version. D'ici la première version, cette politique couvre le code, le processus de compilation et l'infrastructure de nos dépôts. Un tableau des versions prises en charge sera ajouté ici dès les premières versions.

## Signaler une vulnérabilité

**Veuillez ne pas signaler de vulnérabilités au moyen de tickets, de discussions ou de demandes de tirage publics.**

Faites un signalement privé de l'une des façons suivantes :

1. **Signalement privé de vulnérabilité sur GitHub (privilégié) :** ouvrez l'onglet **Security** du dépôt concerné et choisissez **Report a vulnerability**.
2. **Courriel :** [security@cannux.ca](mailto:security@cannux.ca), avec « SÉCURITÉ » dans l'objet.

Veuillez inclure autant de ces renseignements que possible :

- le dépôt, le paquet et la version ou la validation concernés
- une description du problème et de ses répercussions
- les étapes pour le reproduire, ou une preuve de concept
- toute correction proposée

Cela comprend tout ce qui pourrait introduire **un contrôle extérieur ou un comportement caché**, comme des connexions réseau inattendues, des adresses codées en dur, des scripts de compilation suspects, ou des différences entre les archives publiées et la source en amont. Trouver ces problèmes est la raison d'être de l'audit de Cannux.

## À quoi vous attendre

Cannux est un petit projet mené par des bénévoles. Nous visons à :

- accuser réception de votre signalement dans un délai de **5 jours ouvrables**
- vous transmettre une première évaluation dans un délai de **10 jours ouvrables**
- vous tenir informé pendant que nous préparons une correction

## Divulgation coordonnée

Nous vous demandons de nous accorder **90 jours** pour corriger le problème avant de le divulguer publiquement, et nous conviendrons du moment avec vous. Une fois la correction disponible, la constatation est consignée dans le [registre d'audit](https://github.com/cannux/cannux-audit) public, et nous vous en attribuerons le mérite, sauf si vous préférez rester anonyme.

## Problèmes dans Debian ou dans les logiciels en amont

Cannux est basé sur Debian. Si la vulnérabilité se trouve dans un paquet Debian plutôt que dans les modifications propres à Cannux, veuillez aussi la signaler à l'équipe de sécurité de Debian à [team@security.debian.org](mailto:team@security.debian.org), ou au projet en amont. Prévenez-nous lorsque vous le faites, afin que nous puissions coordonner nos efforts.

## Protection des chercheurs

Nous n'intenterons ni n'appuierons aucune poursuite contre quiconque recherche et signale de bonne foi une vulnérabilité conformément à cette politique, à condition d'éviter de nuire aux utilisateurs, d'accéder aux données d'autrui ou de perturber nos services.
