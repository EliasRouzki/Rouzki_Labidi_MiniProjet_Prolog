:- encoding(utf8).
% Elias Rouzki et Mohamed Labidi | Fondements avancés de l’IA

:- ensure_loaded(rouzki_labidi_main).
:- use_module(library(plunit)).
:- begin_tests(diagnostic).

test(inventaire) :-
    setof(P,T^probleme(P,T),Ps), length(Ps,16),
    forall(member(P,Ps),(affecte(P,_,_),fiche(P,_,_,_,_,_,_))).

test(profils, [forall(affecte(P,C,O))]) :-
    culture(C,_), organe(O),
    findall(N,symptome(P,O,_,N),S),sum_list(S,80),
    findall(W,condition_favorable(P,_,W),K),sum_list(K,20),
    findall(A,indice(P,O,A,_),As),sort(As,U),same_length(As,U).

test(cas_complets, [forall(affecte(P,C,O))]) :-
    once(piste(C,O,F,P)),
    findall(K-oui,indice(P,O,K,_),R),
    diagnostic(C,O,F,R,probable,[resultat(P,100,_,_,_,_)|_]).

test(modes, [forall(probleme(P,_))]) :-
    once(plan(P,biologique,_,A,_)),once(plan(P,conventionnel,_,B,_)),A\=B.

test(absence) :- diagnostic(tomate,feuille,taches,[],insuffisant,[]).
test(hors_domaine) :- diagnostic(poivron,tubercule,taches,[],insuffisant,[]).
test(meteo_seule) :-
    diagnostic(tomate,feuille,taches,[humidite_elevee-oui],insuffisant,[]).
test(organe_distinct) :-
    diagnostic(pomme_de_terre,tubercule,taches,[duvet_blanc-oui],insuffisant,[]).
test(ambiguite) :-
    diagnostic(tomate,feuille,taches,[halo_jaune-oui],incertain,
      [resultat(tache_bacterienne,25,1,_,_,_),resultat(alternariose,20,1,_,_,_)]).
test(inconnu) :-
    score(mildiou,feuille,[duvet_blanc-oui,taches_huileuses-inconnu],35,_,_,_).
test(negatif) :-
    score(mildiou,feuille,[duvet_blanc-oui,taches_huileuses-non],20,_,_,_).
test(doublon) :-
    score(mildiou,feuille,[duvet_blanc-oui,duvet_blanc-oui],35,_,_,_).
test(ex_aequo) :-
    decision([resultat(a,80,3,[],[],[]),resultat(b,80,3,[],[],[])],incertain).
test(ecart_limite) :-
    decision([resultat(a,65,2,[],[],[]),resultat(b,50,2,[],[],[])],probable).
test(saison) :- ordonner(ete,[pluie_recente,temperature_elevee],[temperature_elevee,pluie_recente]).
test(stade) :- contexte(maturation,fruits_murs,oui).
test(isolement) :-
    diagnostic(tomate,feuille,taches,[duvet_blanc-oui,taches_huileuses-oui],probable,_),
    diagnostic(tomate,feuille,taches,[],insuffisant,[]).

:- end_tests(diagnostic).
