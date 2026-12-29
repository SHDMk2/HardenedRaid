# v1.122 — tests manuels : compatibilité Vanilla Gravship Expanded

Correctif : les armes de gravship (pièces qui exigent un terrain fourni seulement par une fondation, comme la
sous-structure, ou artillerie de vaisseau VGE `CompProperties_WorldArtillery`) sortent du catalogue des camps de
siège, des équipes d'appui, des tourelles de colonie et des tourelles de camion.

Mode dev conseillé (logs Hardened Raids visibles). Repère : la ligne de log « siège : catalogue — … » au chargement.

## A. Sans VGE : rien ne change

1. **Jeu de base + Hardened Raids, sans Odyssey.** Lancer une partie. La ligne « siège : catalogue » liste les mêmes
   artilleries et tourelles qu'en v1.121, et « armes de gravship écartées () » est vide. Aucune erreur rouge.
2. **Jeu de base + Odyssey + Hardened Raids.** Même vérification : même catalogue qu'en v1.121, liste « armes de
   gravship écartées » vide.
3. **Avec ta liste de mods habituelle (CE, Fortifications, VFE Security…) sans VGE.** Comparer la ligne
   « siège : catalogue » avec celle d'un log v1.121 : identique.
4. Siège forcé (palier 2+) : le camp se monte comme avant (artillerie au parc, arc de tourelles, sacs de sable).

## B. Avec VGE Chapter 1 + Chapter 2 (+ Odyssey)

5. Au chargement : « armes de gravship écartées » liste au moins `VGE_GaussGun`, `VGE_JavelinPod`,
   `VGE_GaussHowitzer`, `VGE_JavelinLauncher`. Aucune arme VGE dans les listes « artilleries » et « tourelles ».
6. Siège forcé (palier 2+), y compris sur une carte où traînent des sous-structures (épave, sous-structure
   endommagée) : aucun plan d'arme VGE, le camp se monte avec les autres pièces.
7. Attaque d'une colonie ennemie (palier 2+) : aucune arme VGE parmi les tourelles périphériques (log « colonie … :
   tourelles périphériques … »).
8. Avec Vehicle Framework : raid motorisé avec camions, aucune arme VGE déchargée (log « tourelles de camion »).

## C. Raids VGE (pas de changement de code, vérifier seulement qu'il n'y a pas d'erreur)

9. Raid Salvagers en dropship (stratégie Siege si possible) : bombardement, atterrissage, camp de siège correct.
10. Même raid découpé en vagues : noter le comportement (un bombardement + un dropship par vague ?) pour décider
    s'il faut changer quelque chose.
11. Raid de gravship ennemi : pas d'erreur ; l'équipage reste vanilla (non modifié par Hardened Raids).

## D. Dotations : matières et couverture (retour GVLT)

Repère : ligne de log « catalogue : matières interdites aux factions néolithiques / médiévales : … » au chargement,
et ligne « armure : … » du plan de raid (mode dev → Hardened Raids → aperçu du plan de raid).

12. Au chargement, la liste des matières interdites contient au moins `Synthread` et `Hyperweave`, et ni `Cloth`, ni
    les cuirs, ni `WoodLog`, ni les métaux. Si `DevilstrandCloth` y figure, c'est la recherche de culture qui le place.
13. Aperçu de raid tribal (impids ou tribu vanilla) aux paliers N2, N4, N5 : aucune pièce en synthread ou hyperweave,
    armes comprises. Raid pirate T4-T5 : rien ne change par rapport à avant (hyperweave possible, comme vanilla).
14. Les mêmes aperçus : chaque dotation contient une pièce qui couvre les jambes (pantalon, tenue tribale, armure
    intégrale) et une qui couvre le torse. Voir F pour le dessous.
15. Raid réel tribal et pirate : aucun raider sans pantalon ; le blindage (armure + casque) est le même qu'avant à
    budget égal.
16. Avec Combat Extended : le gilet tactique / sac est toujours là, et le pantalon aussi.

## E. Réglage « Uniformisation de l'équipement » (point 3 du retour GVLT)

Repère : aperçu du plan de raid (mode dev → Hardened Raids) : sous chaque groupe, la dotation de référence puis les
lignes « variante N (x %) ».

17. Réglage à 100 % (défaut) : aucune ligne « variante », dotations identiques à celles d'avant ce réglage (même
    graine = mêmes objets).
18. Réglage à 70 % : 4 variantes par groupe, proches de la référence ; en jeu, environ 7 raiders sur 10 portent la
    référence.
19. Réglage à 0 % : 8 variantes par groupe, nettement différentes (armes et tenues) ; plus aucun groupe uniforme.
    Toujours pas de synthread / hyperweave chez les tribaux, toujours un pantalon.
20. À 0 % puis à 100 %, même menace : l'effectif du raid reste du même ordre (le prix suit l'équipement réel).
21. Raid en plusieurs vagues à 50 % : les vagues suivantes ont les mêmes variantes que la première.
22. Gros raid (300 raiders, 0 %) : pas de gel notable au déclenchement (8 variantes × 2 groupes à calculer).
23. Le réglage se sauvegarde (quitter / relancer le jeu) et s'affiche en anglais et en français.

## F. Niveau des objets et dessous (raid impid du 2026-12-29)

Les lignes de log demandent l'option « Journal détaillé (log) » des réglages du mod.

24. Aperçu puis raid réel impid / tribal, tous paliers : aucun vêtement ni armure médiéval (plates, cotte de mailles, gambison…)
    sur les raiders ordinaires. Seuls les chefs (`Tribal_ChiefMelee`, `Tribal_ChiefRanged`) portent l'armure de plates : partie
    « chefs: » de l'aperçu.
25. Chaque dotation a une pièce à même la peau sur les jambes, y compris sous une armure intégrale, sauf si aucune pièce de la
    faction n'est compatible.
26. L'armure lourde n'est jamais remplacée par une légère à cause du dessous : raid pirate T3 à T5, mêmes armures et casques
    qu'avant, avec au plus un pantalon en plus.
