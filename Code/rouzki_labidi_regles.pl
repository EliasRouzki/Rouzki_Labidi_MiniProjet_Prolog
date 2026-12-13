:- encoding(utf8).
% Elias Rouzki et Mohamed Labidi | Fondements avancés de l’IA
:- use_module(library(apply)).

:- ensure_loaded(rouzki_labidi_faits).
:- use_module(library(lists)).

% Première sélection par culture et organe.
candidat(C, O, P) :- affecte(P, C, O), probleme(P, _).

% Les indices appartiennent à une famille visuelle. Le symptôme principal
% oriente les questions sans exclure une maladie au vocabulaire voisin.
famille(taches, [mildiou,alternariose,septoriose,tache_bacterienne,anthracnose,
                 gale_commune,rhizoctoniose,necrose_apicale,coup_de_soleil]).
famille(deformation_ou_fletrissement, [fusariose,pucerons,acariens,nematodes_a_galles]).
famille(trous_ou_insectes, [doryphore,altises,pucerons,acariens]).
famille(fissures, [fissuration_fruits]).

piste(C,O,F,P) :- candidat(C,O,P), famille(F,Ps), member(P,Ps).
selection(C,O,F,Ps) :- setof(P,piste(C,O,F,P),Ps).

% Les poids restent attachés au bon organe.
indice(P,O,S,W) :- symptome(P,O,S,W).
indice(P,_,S,W) :- condition_favorable(P,S,W).

questions(Ps,O,Ss,Cs) :-
    setof(S,P^W^(member(P,Ps),symptome(P,O,S,W)),Ss),
    setof(K,P^W^(member(P,Ps),condition_favorable(P,K,W)),Cs).

% Le stade évite de reposer une question. La saison oriente la première
% observation météo, sans transformer la saison en preuve.
contexte(maturation,fruits_murs,oui).
contexte(semis,jeunes_plants,oui).
priorite(ete,temperature_elevee).
priorite(hiver,temperature_basse).
priorite(printemps,pluie_recente).
priorite(automne,humidite_elevee).
ordonner(S,L,[X|R]) :- priorite(S,X), selectchk(X,L,R), !.
ordonner(_,L,L).
