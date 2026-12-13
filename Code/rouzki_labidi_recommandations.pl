:- encoding(utf8).
% Elias Rouzki et Mohamed Labidi | Fondements avancés de l’IA

:- ensure_loaded(rouzki_labidi_faits).

% fiche(Probleme, Cycle, Verification, Action, Prevention, Bio, Conventionnel).
fiche(mildiou,
    "Le mildiou se propage rapidement en période fraîche et humide.",
    "Rechercher un duvet blanc au revers ou une chair brun rouge sous la peau.",
    "Isoler les lots suspects et limiter le mouillage du feuillage.",
    "Éliminer les repousses et espacer les plants.",
    "Renforcer la surveillance après les pluies.",
    "Consulter le bulletin local de risque de mildiou.").

fiche(alternariose,
    "Les résidus contaminés peuvent relancer les infections après les pluies.",
    "Chercher des anneaux sur les feuilles ou une zone sèche sous les lésions du tubercule.",
    "Retirer les débris atteints.",
    "Alterner les cultures et arroser au pied.",
    "Pailler pour réduire les éclaboussures.",
    "Faire évaluer le risque avant toute protection contre Alternaria.").

fiche(septoriose,
    "Les éclaboussures dispersent les spores depuis les débris.",
    "Observer à la loupe les points noirs au centre des petites taches.",
    "Retirer les feuilles basses atteintes par temps sec.",
    "Tuteurer et éviter les éclaboussures.",
    "Utiliser un paillage propre.",
    "Vérifier la progression sur les nouvelles feuilles avant décision.").

fiche(fusariose,
    "Le champignon du sol colonise les vaisseaux et gêne la circulation de la sève.",
    "Vérifier le brunissement des vaisseaux et le caractère unilatéral du flétrissement.",
    "Isoler les plants suspects et nettoyer les outils.",
    "Choisir des variétés résistantes après identification.",
    "Étudier le greffage sur porte-greffe résistant.",
    "Faire identifier la race avant de choisir une variété résistante.").

fiche(anthracnose,
    "Une infection précoce peut devenir visible à maturité du fruit.",
    "Chercher une dépression ronde et des masses rosées par temps humide.",
    "Écarter les fruits atteints du lot.",
    "Récolter régulièrement et limiter les éclaboussures.",
    "Pailler et éviter le contact fruit-sol.",
    "Évaluer le risque sur les lots voisins avant toute intervention.").

fiche(gale_commune,
    "La bactérie du sol atteint les jeunes tubercules, surtout en terrain sec et alcalin.",
    "Vérifier que les plaques liégeuses font partie de la peau.",
    "Trier les tubercules et contrôler la régularité de l’humidité.",
    "Employer des plants certifiés et éviter le chaulage sans analyse.",
    "Choisir une rotation adaptée à la parcelle.",
    "Faire analyser le pH avant une correction du sol.").

fiche(rhizoctoniose,
    "Les structures noires persistent sur les tubercules et dans le sol.",
    "Distinguer les amas noirs adhérents des lésions liégeuses.",
    "Écarter les tubercules atteints de la plantation.",
    "Planter en sol ressuyé avec des plants sains.",
    "Privilégier une rotation longue.",
    "Faire contrôler le lot de semences avant plantation.").

fiche(tache_bacterienne,
    "Les bactéries se dispersent par les projections d’eau et les manipulations.",
    "Faire distinguer les taches bactériennes des taches fongiques en laboratoire.",
    "Éviter de manipuler les plants mouillés.",
    "Utiliser des semences saines et désinfecter les outils.",
    "Limiter les éclaboussures par paillage.",
    "Demander une confirmation bactérienne avant de choisir une intervention.").

fiche(pucerons,
    "Les colonies prélèvent la sève des pousses et produisent du miellat.",
    "Inspecter les jeunes feuilles au revers pour localiser les colonies.",
    "Retirer les foyers très localisés.",
    "Surveiller les jeunes pousses et préserver les auxiliaires.",
    "Favoriser les coccinelles et les chrysopes.",
    "Évaluer les colonies et les auxiliaires avant de décider.").

fiche(doryphore,
    "Larves et adultes consomment les feuilles après la sortie des adultes du sol.",
    "Rechercher les adultes rayés et les larves rougeâtres.",
    "Ramasser les individus sur les petits foyers.",
    "Éloigner la culture de la parcelle précédente.",
    "Installer un filet adapté avant la colonisation.",
    "Mesurer la défoliation et consulter les seuils locaux.").

fiche(acariens,
    "Les acariens se multiplient rapidement par chaleur sèche et ponctuent les feuilles.",
    "Observer le revers à la loupe pour confirmer les acariens mobiles.",
    "Limiter la poussière et le stress hydrique.",
    "Inspecter régulièrement le revers des feuilles.",
    "Étudier le recours aux acariens prédateurs.",
    "Évaluer la population et préserver les prédateurs.").

fiche(altises,
    "Les adultes perforent les feuilles et les jeunes plants sont vulnérables.",
    "Repérer les petits coléoptères qui sautent quand on les dérange.",
    "Protéger les jeunes plants encore indemnes.",
    "Surveiller dès la levée.",
    "Installer un filet anti-insectes avant arrivée des adultes.",
    "Mesurer les pertes de surface foliaire avant intervention.").

fiche(necrose_apicale,
    "Un apport irrégulier en eau peut limiter le transport du calcium vers le fruit.",
    "Vérifier que la lésion démarre au pôle opposé au pédoncule.",
    "Régulariser les apports en eau.",
    "Maintenir une humidité stable au sol.",
    "Utiliser un paillage organique.",
    "Contrôler la distribution du goutte-à-goutte et analyser le sol.").

fiche(coup_de_soleil,
    "Un fruit soudain exposé peut subir une lésion thermique.",
    "Vérifier si la zone pâle correspond à la face exposée.",
    "Protéger les fruits exposés par un ombrage adapté.",
    "Éviter les effeuillages excessifs.",
    "Préserver la couverture foliaire.",
    "Adapter le calendrier de taille et contrôler l’ombrage.").

fiche(fissuration_fruits,
    "Après un apport brutal en eau, le fruit peut gonfler plus vite que sa peau.",
    "Examiner les fissures radiales ou circulaires autour du pédoncule.",
    "Stabiliser les apports en eau et trier les fruits.",
    "Éviter les alternances de sécheresse et d’excès d’eau.",
    "Pailler pour stabiliser l’humidité.",
    "Contrôler le débit et fractionner les apports.").

fiche(nematodes_a_galles,
    "Les larves du sol pénètrent dans les racines et induisent des galles.",
    "Faire analyser des racines et du sol pour identifier le nématode.",
    "Éviter de déplacer la terre de la zone atteinte.",
    "Nettoyer les outils et choisir une rotation selon l’espèce.",
    "Étudier des cultures non hôtes avec un conseiller.",
    "Faire quantifier la population avant le choix du porte-greffe.").


plan(P,Mode,Action,Conseil,Prevention) :-
    fiche(P,_,_,Action,Prevention,B,C),
    (Mode=biologique, Conseil=B ; Mode=conventionnel, Conseil=C).

precautions(P,Mode) :-
    ( probleme(P,trouble_physiologique)
    -> writeln("Trouble physiologique : aucun pesticide proposé. DAR sans objet.")
    ; writeln("Aucun produit prescrit. Vérifier l’homologation ONSSA pour la culture et la cible."),
      (Mode=biologique -> writeln("Vérifier aussi la conformité en production biologique.") ; true),
      writeln("Respecter l’étiquette, les protections, le délai de rentrée et le délai avant récolte (DAR)."),
      writeln("Le DAR dépend du produit et de l’usage. Sans indication vérifiée, ne pas appliquer.")
    ).
