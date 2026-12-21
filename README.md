# Template LaTeX : rapport et soutenance de stage (INSA)

Un point de départ pour rédiger son **rapport de stage** et préparer sa **soutenance** en LaTeX, aux couleurs de l'INSA Rouen Normandie.

- `rapport/` : rapport de stage avec la charte graphique INSA (page de garde, en-têtes, pied de page), bibliographie biblatex, acronymes et lexique, exemples de figure, de schéma TikZ, de tableau et de bloc de code.
- `soutenance/` : présentation Beamer 16:9 (thème `Simple`), slide « Partie N » automatique avant chaque section, logo INSA en pied de slide, exemples de colonnes, de blocs, d'animation avant/après et de schéma.
- `images/` : images partagées par le rapport et la soutenance.

> Template non officiel, réalisé par des élèves. Il n'est ni fourni ni validé par l'INSA : vérifiez les consignes de votre département.

## Utilisation

1. Cliquez sur **Use this template** (en haut de la page GitHub) pour créer votre propre dépôt, de préférence **privé** : un rapport de stage contient souvent des informations confidentielles de l'entreprise.
2. Remplissez les champs marqués `A REMPLIR` dans `rapport/rapport.tex` et `soutenance/presentation.tex`.
3. Remplacez `images/logo_entreprise.pdf` par le logo de votre entreprise (même nom, ou modifiez les appels).
4. Écrivez votre contenu dans `rapport/sections/` et `soutenance/sections/`.

## Compiler

Dépendances : une distribution TeX (TeX Live ou MiKTeX) avec `pdflatex`, `biber`, `makeglossaries` et `latexmk`, ainsi que `pygmentize` (paquet Python `pygments`, utilisé par `minted` pour les blocs de code).

Tout compiler depuis la racine :

```bash
make
```

Ou séparément :

```bash
cd rapport && make
```

```bash
cd soutenance && latexmk -pdf presentation.tex
```

Sur **Overleaf** : importez le dépôt, puis dans *Menu > Main document*, choisissez `rapport/rapport.tex` ou `soutenance/presentation.tex`.

Les deux projets trouvent leurs images dans `../images/` grâce à `\graphicspath{{./}{../}}`, ce qui permet d'utiliser une même capture dans le rapport et dans la soutenance.

## Astuces

- **Acronymes et lexique** : définis une seule fois dans `rapport/sections/lexique.tex`, utilisés avec `\acrshort{cle}`, `\acrfull{cle}` ou `\gls{cle}`. Seules les entrées utilisées apparaissent dans le rapport.
- **Bibliographie** : ajoutez vos sources dans `rapport/rapport.bib` et citez-les avec `\autocite{cle}`.
- **Image pas encore prête** dans la soutenance : `\placeholder{4cm}{texte}` affiche un cadre gris à sa place.
- **Chronométrage** : notez la durée prévue de chaque partie en commentaire (`% TIMING ~3 min`) en tête de chaque fichier de section.

## Crédits

- Classe du rapport (`rapport/charte_graphique_INSA/classeRapport.sty`) : auteur initial inconnu, modifiée par Jean-Baptiste Louvet et Yves Le Guennec, mise à jour à la charte graphique 2023 par Alexis Imbert et Kévin Laurent.
- Les logos et éléments graphiques INSA appartiennent à l'INSA Rouen Normandie.
- Organisation en dépôt unique rapport + soutenance, exemples et thème de soutenance adaptés par Nathan Legendre.
