# Contributing to Cannux

*[Français plus bas](#contribuer-à-cannux)*

Thank you for helping build Cannux, a sovereign Canadian Linux distribution. This guide applies to every repository in the [Cannux organization](https://github.com/cannux) unless a repository has its own `CONTRIBUTING.md`.

Everyone taking part is expected to follow our [Code of Conduct](CODE_OF_CONDUCT.md).

## Ways to help

You don't need to write code to contribute. We need:

- **Code reviewers and security researchers** for the audit, starting with the compiler toolchain, core libraries, package manager, kernel and bootloader
- **Developers** for packaging, build tooling and the review ledger
- **Writers and translators** for documentation in English and French
- **Designers** for artwork, the website and the installer
- **Testers** once the first preview ISO is available
- **Sysadmins** for the mirror, apt repository and build servers

Not sure where to start? Say hello in [Discussions](https://github.com/cannux/cannux/discussions) and tell us what interests you.

## Before you start

- **Small fixes** (typos, broken links, clear bugs): open a pull request directly.
- **Larger changes** (new features, new packages, changes to how the project works): open an issue or a discussion first, so the work can be agreed before you spend time on it.
- **Security vulnerabilities:** do not open a public issue. Follow the [security policy](SECURITY.md).
- **Project decisions** (for example the foundation distro or the default desktop) are recorded as decision records in [`cannux/cannux`](https://github.com/cannux/cannux), after public discussion. How decisions are made is set out in [`GOVERNANCE.md`](GOVERNANCE.md).

## Making a change

1. Fork the repository and create a branch from `main` with a short, descriptive name, e.g. `fix-fr-typo` or `add-grub-theme`.
2. Make your change. Keep each pull request focused on one thing.
3. Commit with a clear message: a short summary line (50 characters or less), a blank line, then what changed and why.
4. **Sign every commit** and **add a sign-off** (see below).
5. Open a pull request against `main` and describe what it does and how you tested it.
6. A maintainer will review it. Every pull request needs at least one approving review before it is merged, and changes to keys, `base-files` or the audit ledger always need a maintainer.

## Signed commits (required)

Cannux is built on verifiable trust, so every commit must be cryptographically signed. The simplest way is to sign with an SSH key you already use for GitHub:

```bash
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/id_ed25519.pub
git config --global commit.gpgsign true
```

Then add the same key on GitHub under **Settings → SSH and GPG keys → New SSH key**, with the key type **Signing Key**. If the key is already there as an authentication key, add it a second time as a signing key. OpenPGP keys work too.

On Windows, give the full path to the key, for example `git config --global user.signingkey "$HOME/.ssh/id_ed25519.pub"` in PowerShell. If your key has a passphrase and you use a graphical tool such as GitHub Desktop, load the key into the Windows SSH agent with `ssh-add` first, as the tool can't ask for the passphrase.

Commits you make in GitHub's web editor are signed by GitHub automatically.

**Unsigned commits:** the `main` branch of every repository only accepts signed commits, so a pull request with unsigned commits can't be merged on GitHub. A maintainer may ask you to sign and force-push (`git commit --amend --no-edit -S -s`, then `git push --force-with-lease`), or may squash your changes locally into one commit, keep you as the author, and sign it themselves. In that case the pull request shows as closed rather than merged, with a comment linking the commit. Please sign your own commits, so maintainers don't have to.

## Sign-off (Developer Certificate of Origin)

By adding a sign-off line to each commit, you certify that you wrote the change or otherwise have the right to submit it under the repository's licence, as set out in the [Developer Certificate of Origin](https://developercertificate.org/). Add it with `-s`:

```bash
git commit -S -s -m "Fix broken link in French README"
```

This adds `Signed-off-by: Your Name <you@example.com>` to the message. Use your real name or a name you are publicly known by.

## Licensing of contributions

Contributions are accepted under the licence of the repository they are made to. Each repository's licence is in its `LICENSE` or `LICENCE` file, or for Debian packaging, in `debian/copyright`. There is no separate contributor licence agreement.

## AI-assisted contributions

You may use AI tools to help with a contribution, on two conditions:

- **Say so.** State in the pull request which tools you used and for what, for example "drafted with an AI assistant, then reviewed and tested". This helps reviewers, and it isn't held against you.
- **You're responsible for it.** Understand every line you submit, check that it's accurate and that it works, and be ready to explain it in review. Don't submit changes you haven't read, or claims (about Cannux, Debian or anything else) you haven't checked.

AI tools must not be used to produce audit ledger entries: a review entry records that a person reviewed the code, and signs for it.

## Code reviews for the audit

Reviews recorded in [`cannux-audit`](https://github.com/cannux/cannux-audit) follow their own process, set out in that repository and in the [reviewer guide](https://github.com/cannux/cannux-audit/blob/main/REVIEWER-GUIDE.md). In short: each review is tied to the SHA-256 hash of the files reviewed and is signed by the reviewer.

## English and French

Cannux is bilingual. User-facing text (the website, READMEs, documentation, the installer) should exist in both English and French. If you can only write one, that's fine: open the pull request and label it `needs-translation`.

## Questions

Ask in [Discussions](https://github.com/cannux/cannux/discussions) or email [cannux@torvos.ca](mailto:cannux@torvos.ca).

---

# Contribuer à Cannux

Merci de contribuer à Cannux, une distribution Linux canadienne souveraine. Ce guide s'applique à tous les dépôts de l'[organisation Cannux](https://github.com/cannux), sauf si un dépôt a son propre fichier `CONTRIBUTING.md`.

Toute personne qui participe doit respecter notre [code de conduite](CODE_OF_CONDUCT.md#francais).

## Façons d'aider

Pas besoin d'écrire du code pour contribuer. Nous avons besoin :

- **d'examinateurs de code et de spécialistes en sécurité** pour l'audit, en commençant par la chaîne de compilation, les bibliothèques de base, le gestionnaire de paquets, le noyau et le chargeur d'amorçage
- **de développeurs** pour l'empaquetage, les outils de compilation et le registre d'examen
- **de rédacteurs et de traducteurs** pour la documentation en français et en anglais
- **de designers** pour les illustrations, le site Web et l'installateur
- **de testeurs** dès que la première image ISO d'aperçu sera disponible
- **d'administrateurs système** pour le miroir, le dépôt apt et les serveurs de compilation

Vous ne savez pas par où commencer? Présentez-vous dans les [Discussions](https://github.com/cannux/cannux/discussions) et dites-nous ce qui vous intéresse.

## Avant de commencer

- **Petites corrections** (coquilles, liens brisés, bogues évidents) : ouvrez directement une demande de tirage (pull request).
- **Changements plus importants** (nouvelles fonctionnalités, nouveaux paquets, changements au fonctionnement du projet) : ouvrez d'abord un ticket ou une discussion, afin que le travail soit convenu avant que vous y consacriez du temps.
- **Vulnérabilités de sécurité :** n'ouvrez pas de ticket public. Suivez la [politique de sécurité](SECURITY.md).
- **Les décisions du projet** (par exemple la distribution de base ou le bureau par défaut) sont consignées dans des registres de décision dans [`cannux/cannux`](https://github.com/cannux/cannux), après une discussion publique. Le processus de décision est décrit dans [`GOVERNANCE.md`](GOVERNANCE.md#gouvernance-de-cannux).

## Proposer un changement

1. Dupliquez (fork) le dépôt et créez une branche à partir de `main` avec un nom court et descriptif, p. ex. `corriger-coquille-fr` ou `ajout-theme-grub`.
2. Faites votre changement. Limitez chaque demande de tirage à un seul sujet.
3. Rédigez un message de validation clair : une ligne de résumé (50 caractères ou moins), une ligne vide, puis ce qui a changé et pourquoi.
4. **Signez chaque validation** et **ajoutez une attestation** (voir plus bas).
5. Ouvrez une demande de tirage vers `main` en décrivant ce qu'elle fait et comment vous l'avez testée.
6. Un responsable l'examinera. Chaque demande de tirage doit recevoir au moins une approbation avant d'être fusionnée, et les changements aux clés, à `base-files` ou au registre d'audit exigent toujours l'approbation d'un responsable.

## Validations signées (obligatoire)

Cannux repose sur une confiance vérifiable : chaque validation (commit) doit donc être signée cryptographiquement. Le plus simple est de signer avec une clé SSH que vous utilisez déjà pour GitHub :

```bash
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/id_ed25519.pub
git config --global commit.gpgsign true
```

Ajoutez ensuite la même clé dans GitHub sous **Settings → SSH and GPG keys → New SSH key**, avec le type **Signing Key**. Si la clé y figure déjà comme clé d'authentification, ajoutez-la une deuxième fois comme clé de signature. Les clés OpenPGP fonctionnent aussi.

Sous Windows, indiquez le chemin complet de la clé, par exemple `git config --global user.signingkey "$HOME/.ssh/id_ed25519.pub"` dans PowerShell. Si votre clé est protégée par une phrase secrète et que vous utilisez un outil graphique comme GitHub Desktop, chargez d'abord la clé dans l'agent SSH de Windows avec `ssh-add`, car l'outil ne peut pas demander la phrase secrète.

Les validations faites dans l'éditeur Web de GitHub sont signées automatiquement par GitHub.

**Validations non signées :** la branche `main` de chaque dépôt n'accepte que des validations signées. Une demande de tirage qui contient des validations non signées ne peut donc pas être fusionnée sur GitHub. Un responsable peut vous demander de signer et de pousser de nouveau (`git commit --amend --no-edit -S -s`, puis `git push --force-with-lease`), ou il peut regrouper vos changements localement en une seule validation, en vous gardant comme auteur, et la signer lui-même. Dans ce cas, la demande de tirage apparaît comme fermée plutôt que fusionnée, avec un commentaire qui renvoie à la validation. Veuillez signer vos propres validations, pour que les responsables n'aient pas à le faire.

## Attestation (Developer Certificate of Origin)

En ajoutant une ligne d'attestation à chaque validation, vous certifiez que vous avez écrit le changement ou que vous avez autrement le droit de le soumettre sous la licence du dépôt, comme le prévoit le [Developer Certificate of Origin](https://developercertificate.org/). Ajoutez-la avec `-s` :

```bash
git commit -S -s -m "Corriger un lien brisé dans le README français"
```

Cela ajoute `Signed-off-by: Votre Nom <vous@exemple.ca>` au message. Utilisez votre vrai nom ou un nom sous lequel vous êtes connu publiquement.

## Licence des contributions

Les contributions sont acceptées sous la licence du dépôt auquel elles sont faites. La licence de chaque dépôt se trouve dans son fichier `LICENSE` ou `LICENCE` ou, pour l'empaquetage Debian, dans `debian/copyright`. Il n'y a pas d'entente de licence de contributeur distincte.

## Contributions assistées par l'IA

Vous pouvez utiliser des outils d'IA pour vous aider à contribuer, à deux conditions :

- **Dites-le.** Indiquez dans la demande de tirage quels outils vous avez utilisés et pour quoi faire, par exemple « rédigé avec un assistant d'IA, puis relu et testé ». Cela aide les examinateurs, et on ne vous le reprochera pas.
- **Vous en êtes responsable.** Comprenez chaque ligne que vous soumettez, vérifiez qu'elle est exacte et qu'elle fonctionne, et soyez prêt à l'expliquer pendant l'examen. Ne soumettez pas de changements que vous n'avez pas lus, ni d'affirmations (sur Cannux, Debian ou autre chose) que vous n'avez pas vérifiées.

Les outils d'IA ne doivent pas servir à produire des entrées du registre d'audit : une entrée d'examen atteste qu'une personne a examiné le code, et elle la signe.

## Examens de code pour l'audit

Les examens consignés dans [`cannux-audit`](https://github.com/cannux/cannux-audit) suivent leur propre processus, décrit dans ce dépôt et dans le [guide de l'examinateur](https://github.com/cannux/cannux-audit/blob/main/REVIEWER-GUIDE.md#guide-de-lexaminateur). En bref : chaque examen est lié à l'empreinte SHA-256 des fichiers examinés et est signé par l'examinateur.

## Français et anglais

Cannux est bilingue. Les textes destinés aux utilisateurs (le site Web, les README, la documentation, l'installateur) doivent exister en français et en anglais. Si vous ne pouvez écrire que dans une langue, ce n'est pas grave : ouvrez la demande de tirage et ajoutez l'étiquette `needs-translation`.

## Questions

Posez vos questions dans les [Discussions](https://github.com/cannux/cannux/discussions) ou écrivez à [cannux@torvos.ca](mailto:cannux@torvos.ca).
