:- encoding(utf8).
% Elias Rouzki et Mohamed Labidi | Fondements avancés de l’IA

% Domaine et vocabulaire
culture(tomate, maraichage).
culture(pomme_de_terre, maraichage).
culture(poivron, maraichage).
organe(feuille).
organe(tige).
organe(fruit).
organe(racine).
organe(tubercule).

mode_production(biologique).
mode_production(conventionnel).

saison(printemps).
saison(ete).
saison(automne).
saison(hiver).

stade(semis).
stade(croissance).
stade(floraison).
stade(fructification).
stade(maturation).

condition_climatique(humidite_elevee).
condition_climatique(temperature_elevee).
condition_climatique(temperature_basse).
condition_climatique(pluie_recente).
condition_climatique(secheresse).
condition_climatique(temps_sec).

condition_environnementale(sol_chaud).
condition_environnementale(fruits_murs).
condition_environnementale(sol_sec).
condition_environnementale(sol_alcalin).
condition_environnementale(sol_froid).
condition_environnementale(sol_humide).
condition_environnementale(jeunes_pousses).
condition_environnementale(pommes_de_terre_proches_annee_precedente).
condition_environnementale(jeunes_plants).
condition_environnementale(irrigation_irreguliere).
condition_environnementale(exposition_solaire_intense).
condition_environnementale(parcelle_deja_infestee).

% Classification
probleme(mildiou, maladie).
probleme(alternariose, maladie).
probleme(septoriose, maladie).
probleme(fusariose, maladie).
probleme(anthracnose, maladie).
probleme(gale_commune, maladie).
probleme(rhizoctoniose, maladie).
probleme(tache_bacterienne, maladie).
probleme(pucerons, ravageur).
probleme(doryphore, ravageur).
probleme(acariens, ravageur).
probleme(altises, ravageur).
probleme(necrose_apicale, trouble_physiologique).
probleme(coup_de_soleil, trouble_physiologique).
probleme(fissuration_fruits, trouble_physiologique).
probleme(nematodes_a_galles, ravageur).

% Combinaisons modélisées uniquement
affecte(mildiou, tomate, feuille).
affecte(mildiou, pomme_de_terre, feuille).
affecte(mildiou, pomme_de_terre, tubercule).
affecte(alternariose, tomate, feuille).
affecte(alternariose, pomme_de_terre, feuille).
affecte(alternariose, pomme_de_terre, tubercule).
affecte(septoriose, tomate, feuille).
affecte(fusariose, tomate, feuille).
affecte(fusariose, tomate, tige).
affecte(anthracnose, tomate, fruit).
affecte(anthracnose, poivron, fruit).
affecte(gale_commune, pomme_de_terre, tubercule).
affecte(rhizoctoniose, pomme_de_terre, tubercule).
affecte(tache_bacterienne, tomate, feuille).
affecte(tache_bacterienne, poivron, feuille).
affecte(pucerons, tomate, feuille).
affecte(pucerons, poivron, feuille).
affecte(doryphore, pomme_de_terre, feuille).
affecte(acariens, tomate, feuille).
affecte(altises, tomate, feuille).
affecte(necrose_apicale, tomate, fruit).
affecte(necrose_apicale, poivron, fruit).
affecte(coup_de_soleil, tomate, fruit).
affecte(coup_de_soleil, poivron, fruit).
affecte(fissuration_fruits, tomate, fruit).
affecte(nematodes_a_galles, tomate, racine).

% symptome(Probleme, Organe, Indice, Poids). Total par profil = 80.
symptome(mildiou, feuille, taches_huileuses, 30).
symptome(mildiou, feuille, duvet_blanc, 35).
symptome(mildiou, feuille, brunissement_rapide, 15).

symptome(mildiou, tubercule, taches_sombres, 25).
symptome(mildiou, tubercule, chair_brun_rouge, 35).
symptome(mildiou, tubercule, pourriture_seche, 20).

symptome(alternariose, feuille, taches_brunes, 20).
symptome(alternariose, feuille, anneaux_concentriques, 40).
symptome(alternariose, feuille, halo_jaune, 20).

symptome(alternariose, tubercule, taches_sombres, 20).
symptome(alternariose, tubercule, lesions_enfoncees, 30).
symptome(alternariose, tubercule, tissu_liegeux_sec, 30).

symptome(septoriose, feuille, petites_taches_rondes, 25).
symptome(septoriose, feuille, centre_gris, 20).
symptome(septoriose, feuille, points_noirs_centraux, 35).

symptome(fusariose, feuille, jaunissement, 20).
symptome(fusariose, feuille, fletrissement, 25).
symptome(fusariose, feuille, jaunissement_unilateral, 35).

symptome(fusariose, tige, brunissement_vasculaire, 50).
symptome(fusariose, tige, fletrissement, 30).

symptome(anthracnose, fruit, taches_rondes, 20).
symptome(anthracnose, fruit, lesions_enfoncees, 30).
symptome(anthracnose, fruit, masses_roses, 30).

symptome(gale_commune, tubercule, lesions_liegeuses, 35).
symptome(gale_commune, tubercule, surface_rugueuse, 25).
symptome(gale_commune, tubercule, croutes_brunes, 20).

symptome(rhizoctoniose, tubercule, croutes_noires, 35).
symptome(rhizoctoniose, tubercule, amas_irreguliers, 20).
symptome(rhizoctoniose, tubercule, amas_adherents, 25).

symptome(tache_bacterienne, feuille, taches_sombres, 25).
symptome(tache_bacterienne, feuille, lesions_humides, 30).
symptome(tache_bacterienne, feuille, halo_jaune, 25).

symptome(pucerons, feuille, petits_insectes, 30).
symptome(pucerons, feuille, feuilles_enroulees, 20).
symptome(pucerons, feuille, miellat_collant, 30).

symptome(doryphore, feuille, feuilles_devorees, 25).
symptome(doryphore, feuille, coleoptere_raye, 35).
symptome(doryphore, feuille, larves_rougeatres, 20).

symptome(acariens, feuille, ponctuations_jaunes, 30).
symptome(acariens, feuille, fines_toiles, 35).
symptome(acariens, feuille, decoloration, 15).

symptome(altises, feuille, petits_trous_ronds, 35).
symptome(altises, feuille, insectes_sauteurs, 30).
symptome(altises, feuille, petits_coleopteres, 15).

symptome(necrose_apicale, fruit, extremite_noire, 35).
symptome(necrose_apicale, fruit, lesion_apicale, 30).
symptome(necrose_apicale, fruit, zone_enfoncee, 15).

symptome(coup_de_soleil, fruit, zone_blanche, 30).
symptome(coup_de_soleil, fruit, face_exposee, 30).
symptome(coup_de_soleil, fruit, peau_dessechee, 20).

symptome(fissuration_fruits, fruit, fissures_visibles, 40).
symptome(fissuration_fruits, fruit, fissures_profondes, 15).
symptome(fissuration_fruits, fruit, fissures_pres_du_pedoncule, 25).

symptome(nematodes_a_galles, racine, galles_racinaires, 50).
symptome(nematodes_a_galles, racine, croissance_ralentie, 20).
symptome(nematodes_a_galles, racine, fletrissement, 10).

% Contexte indicatif, total par problème = 20.
condition_favorable(mildiou, humidite_elevee, 10).
condition_favorable(mildiou, temperature_basse, 10).
condition_favorable(alternariose, pluie_recente, 10).
condition_favorable(alternariose, temperature_elevee, 10).
condition_favorable(septoriose, humidite_elevee, 10).
condition_favorable(septoriose, pluie_recente, 10).
condition_favorable(fusariose, sol_chaud, 20).
condition_favorable(anthracnose, humidite_elevee, 10).
condition_favorable(anthracnose, fruits_murs, 10).
condition_favorable(gale_commune, sol_sec, 10).
condition_favorable(gale_commune, sol_alcalin, 10).
condition_favorable(rhizoctoniose, sol_froid, 10).
condition_favorable(rhizoctoniose, sol_humide, 10).
condition_favorable(tache_bacterienne, temperature_elevee, 10).
condition_favorable(tache_bacterienne, humidite_elevee, 10).
condition_favorable(pucerons, jeunes_pousses, 20).
condition_favorable(doryphore, pommes_de_terre_proches_annee_precedente, 20).
condition_favorable(acariens, temps_sec, 10).
condition_favorable(acariens, temperature_elevee, 10).
condition_favorable(altises, jeunes_plants, 20).
condition_favorable(necrose_apicale, irrigation_irreguliere, 20).
condition_favorable(coup_de_soleil, exposition_solaire_intense, 20).
condition_favorable(fissuration_fruits, irrigation_irreguliere, 20).
condition_favorable(nematodes_a_galles, parcelle_deja_infestee, 20).
