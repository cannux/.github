# Cannux Governance

*[Français plus bas](#gouvernance-de-cannux)*

This document describes how Cannux is run: who makes decisions, how they are made, and how that will change as the project grows. It applies to every repository in the [Cannux organization](https://github.com/cannux).

## Principles

- **Open by default.** Discussions, decisions, reviews and code happen in public, except for security reports under the [security policy](SECURITY.md).
- **No outside control.** No company, government or other single outside party may direct the project. Funding and affiliations that could affect a decision are disclosed.
- **Decisions are written down.** Important decisions are recorded as [decision records](https://github.com/cannux/cannux/tree/main/decisions), with the reasons and the alternatives considered.
- **Trust is earned and verifiable.** Commits are signed, reviews are recorded in the [audit ledger](https://github.com/cannux/cannux-audit), and responsibilities are granted on the basis of sustained, visible contribution.

## Current stage: founder-led

Cannux is a young project with one active maintainer. Until the conditions for a council (below) are met, the project is **founder-led**:

- The founder, **Torvos**, is the project lead and has the final say on decisions.
- The founder commits to the same process as everyone else: decisions are discussed in public first and recorded as decision records.
- The founder works to bring in other maintainers and to move the project to council governance as soon as the conditions are met.

## Roles

| Role | Who | Responsibilities |
| --- | --- | --- |
| **Contributor** | Anyone who opens an issue, a discussion or a pull request | Follows the [contributing guide](CONTRIBUTING.md) and the [code of conduct](CODE_OF_CONDUCT.md) |
| **Reviewer** | Contributors approved to record reviews in the audit ledger | Reviews code for the audit and signs ledger entries |
| **Maintainer** | Members of the `@cannux/maintainers` team | Reviews and merges pull requests, triages issues, takes part in decisions, upholds the code of conduct |
| **Project lead** | The founder, during the founder-led stage | Makes final decisions when consensus is not reached |

Maintainers are listed in [`MAINTAINERS.md`](MAINTAINERS.md).

### Becoming a reviewer or maintainer

- **Reviewer:** after at least three accepted reviews or substantial contributions, a contributor can be nominated by any maintainer, or can ask to be. A maintainer approves the nomination in public.
- **Maintainer:** after at least three months of sustained contribution, a contributor can be nominated by a maintainer. The nomination is open for comment for at least seven days. During the founder-led stage, the project lead decides. Under council governance, the council decides by majority vote.

All maintainers and reviewers must sign their commits and ledger entries, and use two-factor authentication on GitHub.

### Stepping down and removal

Anyone can step down at any time by saying so publicly. Maintainers or reviewers who have been inactive for six months may be moved to emeritus status after being asked. A maintainer or reviewer can be removed for serious or repeated breaches of the code of conduct or of this document, by decision of the project lead or, under council governance, by a two-thirds vote of the council, excluding the person concerned.

## How decisions are made

1. **Everyday changes** (fixes, documentation, routine packaging) are decided through pull request review. One maintainer approval is enough, except where [`CODEOWNERS`](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners) requires more.
2. **Significant decisions** (the foundation distribution, defaults, infrastructure, policy, anything hard to reverse) start as a public discussion in [Discussions](https://github.com/cannux/cannux/discussions), stay open for at least seven days, and are recorded as a decision record.
3. **Lazy consensus:** if no maintainer objects within the discussion period, the proposal is accepted.
4. **If consensus is not reached,** the project lead decides during the founder-led stage. Under council governance, the council decides by majority vote.

## Moving to a council

When Cannux has **at least three active maintainers who have each been active for at least three months**, the project moves to council governance:

- All active maintainers form the **Maintainer Council**.
- The council makes decisions by consensus where possible and by majority vote otherwise.
- The council elects a **chair** each year to run meetings and break ties. The chair has no other special powers.
- The founder becomes a regular council member, with one vote.

The move is recorded as a decision record.

## Signing keys

The Cannux archive signing keys protect every Cannux install. Their custody is governed separately and recorded in [`cannux/cannux`](https://github.com/cannux/cannux):

- The private keys are kept offline on hardware tokens and never stored in any repository or CI system.
- During the founder-led stage, the founder holds the keys. Once there are other maintainers, at least two trusted maintainers hold backups, so the project never depends on one person.
- Creating, rotating or revoking a key requires a decision record.

## Conflicts of interest

Maintainers disclose employment, funding or other relationships that could affect a decision, and step back from decisions where such a conflict exists. Donations or sponsorships do not come with any say in the project's technical direction.

## Code of conduct

Everyone in the project follows the [code of conduct](CODE_OF_CONDUCT.md). Maintainers are responsible for enforcing it. Reports can be sent privately to [conduct@cannux.ca](mailto:conduct@cannux.ca).

## Changing this document

Changes to this document are significant decisions: they are discussed publicly for at least fourteen days and recorded as a decision record.

---

# Gouvernance de Cannux

Ce document décrit le fonctionnement de Cannux : qui prend les décisions, comment elles sont prises et comment cela évoluera à mesure que le projet grandit. Il s'applique à tous les dépôts de l'[organisation Cannux](https://github.com/cannux).

## Principes

- **Ouvert par défaut.** Les discussions, les décisions, les examens et le code sont publics, sauf les signalements de sécurité visés par la [politique de sécurité](SECURITY.md#politique-de-sécurité).
- **Aucun contrôle extérieur.** Aucune entreprise, aucun gouvernement ni aucune autre partie externe ne peut diriger le projet. Le financement et les affiliations qui pourraient influencer une décision sont divulgués.
- **Les décisions sont consignées.** Les décisions importantes sont consignées dans des [registres de décision](https://github.com/cannux/cannux/tree/main/decisions), avec les raisons et les options envisagées.
- **La confiance se mérite et se vérifie.** Les validations sont signées, les examens sont consignés dans le [registre d'audit](https://github.com/cannux/cannux-audit), et les responsabilités sont confiées en fonction de contributions soutenues et visibles.

## Étape actuelle : direction par le fondateur

Cannux est un jeune projet qui compte un seul responsable actif. Jusqu'à ce que les conditions de création d'un conseil (plus bas) soient remplies, le projet est **dirigé par son fondateur** :

- Le fondateur, **Torvos**, est le chef de projet et a le dernier mot sur les décisions.
- Le fondateur s'engage à suivre le même processus que tout le monde : les décisions sont d'abord discutées publiquement, puis consignées dans des registres de décision.
- Le fondateur s'efforce d'accueillir d'autres responsables et de passer à une gouvernance par conseil dès que les conditions sont remplies.

## Rôles

| Rôle | Qui | Responsabilités |
| --- | --- | --- |
| **Contributeur** | Toute personne qui ouvre un ticket, une discussion ou une demande de tirage | Respecte le [guide de contribution](CONTRIBUTING.md#contribuer-à-cannux) et le [code de conduite](CODE_OF_CONDUCT.md#francais) |
| **Examinateur** | Contributeurs autorisés à consigner des examens dans le registre d'audit | Examine du code pour l'audit et signe les entrées du registre |
| **Responsable** | Membres de l'équipe `@cannux/maintainers` | Examine et fusionne les demandes de tirage, trie les tickets, participe aux décisions, fait respecter le code de conduite |
| **Chef de projet** | Le fondateur, pendant l'étape de direction par le fondateur | Prend les décisions finales lorsqu'aucun consensus n'est atteint |

Les responsables sont énumérés dans [`MAINTAINERS.md`](MAINTAINERS.md).

### Devenir examinateur ou responsable

- **Examinateur :** après au moins trois examens acceptés ou contributions importantes, un contributeur peut être proposé par un responsable, ou demander à l'être. Un responsable approuve la proposition publiquement.
- **Responsable :** après au moins trois mois de contribution soutenue, un contributeur peut être proposé par un responsable. La proposition reste ouverte aux commentaires pendant au moins sept jours. Pendant l'étape de direction par le fondateur, le chef de projet décide. Sous une gouvernance par conseil, le conseil décide à la majorité.

Tous les responsables et examinateurs doivent signer leurs validations et leurs entrées au registre, et utiliser l'authentification à deux facteurs sur GitHub.

### Départ et retrait

Toute personne peut se retirer en tout temps en l'annonçant publiquement. Les responsables ou examinateurs inactifs depuis six mois peuvent, après qu'on le leur a demandé, passer au statut d'émérite. Un responsable ou un examinateur peut être retiré pour des manquements graves ou répétés au code de conduite ou au présent document, par décision du chef de projet ou, sous une gouvernance par conseil, par un vote des deux tiers du conseil, sans la participation de la personne concernée.

## Prise de décision

1. **Les changements courants** (corrections, documentation, empaquetage de routine) sont décidés par l'examen des demandes de tirage. L'approbation d'un seul responsable suffit, sauf lorsque le fichier [`CODEOWNERS`](https://docs.github.com/fr/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners) en exige davantage.
2. **Les décisions importantes** (la distribution de base, les réglages par défaut, l'infrastructure, les politiques, tout ce qui est difficile à renverser) commencent par une discussion publique dans les [Discussions](https://github.com/cannux/cannux/discussions), restent ouvertes au moins sept jours et sont consignées dans un registre de décision.
3. **Consensus tacite :** si aucun responsable ne s'y oppose pendant la période de discussion, la proposition est acceptée.
4. **En l'absence de consensus,** le chef de projet décide pendant l'étape de direction par le fondateur. Sous une gouvernance par conseil, le conseil décide à la majorité.

## Passage à un conseil

Lorsque Cannux compte **au moins trois responsables actifs, chacun actif depuis au moins trois mois**, le projet passe à une gouvernance par conseil :

- Tous les responsables actifs forment le **Conseil des responsables**.
- Le conseil prend ses décisions par consensus lorsque c'est possible, et à la majorité sinon.
- Le conseil élit chaque année une **présidence** chargée d'animer les réunions et de trancher en cas d'égalité. La présidence n'a aucun autre pouvoir particulier.
- Le fondateur devient un membre ordinaire du conseil, avec une voix.

Ce passage est consigné dans un registre de décision.

## Clés de signature

Les clés de signature de l'archive de Cannux protègent chaque installation de Cannux. Leur garde est régie séparément et consignée dans [`cannux/cannux`](https://github.com/cannux/cannux) :

- Les clés privées sont conservées hors ligne sur des jetons matériels et ne sont jamais stockées dans un dépôt ou un système d'intégration continue.
- Pendant l'étape de direction par le fondateur, le fondateur détient les clés. Dès qu'il y a d'autres responsables, au moins deux responsables de confiance en détiennent des copies de sauvegarde, afin que le projet ne dépende jamais d'une seule personne.
- La création, le remplacement ou la révocation d'une clé exige un registre de décision.

## Conflits d'intérêts

Les responsables divulguent tout emploi, financement ou autre relation qui pourrait influencer une décision, et se retirent des décisions où un tel conflit existe. Les dons et commandites ne donnent aucun droit de regard sur l'orientation technique du projet.

## Code de conduite

Toutes les personnes qui participent au projet respectent le [code de conduite](CODE_OF_CONDUCT.md#francais). Les responsables sont chargés de le faire respecter. Les signalements peuvent être envoyés en privé à [conduct@cannux.ca](mailto:conduct@cannux.ca).

## Modifier ce document

Les modifications au présent document sont des décisions importantes : elles sont discutées publiquement pendant au moins quatorze jours et consignées dans un registre de décision.
