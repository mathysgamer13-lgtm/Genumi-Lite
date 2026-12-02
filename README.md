# Genumi Lite – version expérimentale N0120

Adaptation de Genumi (LeJoueurStar, GPL-3.0). Cible : NumWorks N0120, Epsilon 26.4.1. Compatibilité non confirmée sur le matériel.

## Compiler gratuitement sans installer de compilateur sur Windows

1. Décompresser le ZIP dans un dossier.
2. Créer un dépôt sur https://github.com/new (privé ou public). Dans le dépôt, Add file > Upload files. Envoyer les fichiers et dossiers extraits, pas le ZIP. Le Makefile doit être à la racine du dépôt. Commit changes.
3. Vérifier la présence de `.github/workflows/build.yml`. Si elle manque, utiliser Add file > Create new file, saisir `.github/workflows/build.yml` puis copier le contenu du fichier fourni. Commit changes.
4. Aller dans Actions > Compiler Genumi Lite. Si nécessaire, cliquer Run workflow. Attendre la fin de la compilation sur GitHub.
5. Ouvrir l'exécution réussie et télécharger l'artefact Genumi_Lite_et_Test. Décompresser cet artefact.
6. Sauvegarder les scripts Python avant toute tentative. Depuis https://my.numworks.com/apps, installer d'abord Test_EADK.nwa seul. Si son nom apparaît, le lancer : il doit afficher Test EADK : OK, puis EXE pour quitter. Si le test plante, ne pas installer Genumi Lite et ne pas changer de firmware. Si le test marche, installer Genumi_Lite.nwa seul et le lancer.

## Touches

Lettres : disposition alphabétique imprimée au-dessus des touches. SHIFT bascule lettres/chiffres. ALPHA bascule minuscules/majuscules. VAR insère %. X,N,T insère =. EXE/OK envoie la question. Haut/bas défile la réponse. Retour efface la saisie ou quitte si vide. Les accents ne sont pas nécessaires pour la recherche. Les questions sont limitées à 156 octets et les réponses à 639 octets ; les réponses ne sont pas conservées après fermeture.

## Changements

- Interface simple utilisant l'API EADK publique, sans grand tampon graphique ni animation.
- Pas d'accès aux adresses internes de stockage, pas de sauvegarde persistante, pas de syscall privé, pas d'effacement manuel du tas.
- Une seule variante visible, métadonnées et icône selon la recette officielle nwlink 0.0.16.
- Base originale et moteur à règles conservés ; prise en charge de « 59 pourcent de 678 » et « 20 pour cent de 250 » (pourcentages entiers positifs uniquement pour ce format). Ce n'est pas une IA générative.
- Petit programme de diagnostic indépendant pour distinguer un problème général de lancement d'un problème spécifique à Genumi Lite.

## Tests et limites

Six tests du moteur exécutés sur ordinateur (voir TESTS_PC.txt). Le compilateur ARM et le SDK n'étaient pas disponibles dans l'environnement de modification ; aucun fichier NWA n'a été généré ni testé sur une calculatrice. La recette GitHub Actions est fournie pour compiler sur une machine disposant des dépendances. Les causes du plantage initial sont des hypothèses, pas un diagnostic confirmé. Ne pas utiliser en mode examen.

Licence GPL-3.0, crédits originaux conservés (voir LICENSE et CREDITS.md).
