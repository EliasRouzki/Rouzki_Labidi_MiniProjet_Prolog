DIAGNOSTIC DES CULTURES MARAÎCHÈRES
Elias Rouzki et Mohamed Labidi — Master IA S1, 2026–2027

Installation
Extraire le ZIP dans un répertoire neuf. Conserver les huit fichiers .pl ensemble.
SWI-Prolog standard avec PL-Unit, sans paquet supplémentaire. Sources UTF-8.
Ouvrir PowerShell à la racine du projet, au niveau du dossier Code.

Démarrage
swipl -q -s Code/rouzki_labidi_main.pl -g demarrer -t halt

Tests
swipl -s Code/rouzki_labidi_tests.pl -g run_tests -t halt

Console graphique SWI-Prolog
Fermer l’ancienne session pour éviter de conserver les faits des exercices.
File > Consult... > Code/rouzki_labidi_main.pl
Au prompt ?- entrer demarrer. (avec le point).
Dans les menus, taper un numéro sans point puis Entrée.
o = oui, n = non, ? ou Entrée = inconnu, q = quitter.
Pour relancer après modification, saisir make. puis demarrer.
Pour tester dans une session neuve, consulter rouzki_labidi_tests.pl puis saisir run_tests.

Exemple reproductible
Choisir 1, 2, 3, 1, 1, 2 (une valeur par ligne).
Tomate / feuille / taches / biologique / printemps / croissance.
Répondre o pour brunissement rapide, duvet blanc, taches huileuses,
humidité élevée et température basse. Pour les autres questions, taper ?.
Le mildiou obtient 100 points sur 100. Cela signifie que le profil correspond
aux observations saisies, sans confirmer la maladie.
Pour un cas incertain, confirmer uniquement halo jaune et laisser le reste inconnu.
Pour un cas insuffisant, laisser tous les signes inconnus.

Exercices au prompt ?- après chargement du fichier principal
selection(tomate,feuille,taches,Ps).
score(mildiou,feuille,[duvet_blanc-oui,taches_huileuses-non],N,Y,D,I).
diagnostic(tomate,feuille,taches,[halo_jaune-oui],Etat,Resultats).
trace.
candidat(tomate,feuille,P).
notrace.

Les fiches ne couvrent qu’une sélection de cas. Aucun produit ni dosage prescrit.
Voir le rapport pour les hypothèses, sources, résultats et limites.
