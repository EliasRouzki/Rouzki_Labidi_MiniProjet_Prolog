:- encoding(utf8).
% Elias Rouzki et Mohamed Labidi | Fondements avancés de l’IA

:- ensure_loaded(rouzki_labidi_confiance).

% Le contexte seul ne suffit jamais. Tri décroissant, ex aequo conservés.
classer(Ps,O,R,Resultats) :-
    findall(Cle-resultat(P,N,K,Y,D,I),
            (member(P,Ps), nb_signes(P,O,R,K), K>0,
             score(P,O,R,N,Y,D,I), Cle is -N), Paires),
    keysort(Paires,Triees),
    findall(X,member(_-X,Triees),Resultats).

decision([],insuffisant).
decision([resultat(_,N,K,_,_,_)|Suite],Etat) :-
    ( N>=65, K>=2,
      (Suite=[] ; Suite=[resultat(_,N2,_,_,_,_)|_], N-N2>=15)
    -> Etat=probable ; Etat=incertain ).

diagnostic(C,O,F,R,Etat,Resultats) :-
    (selection(C,O,F,Ps) -> classer(Ps,O,R,Resultats) ; Resultats=[]),
    decision(Resultats,Etat).
