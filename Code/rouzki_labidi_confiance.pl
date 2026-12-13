:- encoding(utf8).
% Elias Rouzki et Mohamed Labidi | Fondements avancés de l’IA

:- ensure_loaded(rouzki_labidi_regles).

% Une réponse absente vaut inconnu. Chaque indice ne compte qu'une fois.
reponse(K,R,V) :- (memberchk(K-X,R) -> V=X ; V=inconnu).

points(P,O,R,V,L,Total) :-
    findall(K-W,(indice(P,O,K,W),reponse(K,R,V)),L),
    findall(N,member(_-N,L),Ns), sum_list(Ns,Total).

% Score pédagogique de concordance, sans interprétation probabiliste.
% Le plafond est de 80 points cliniques + 20 contextuels.
score(P,O,R,Note,Oui,Non,Inconnus) :-
    points(P,O,R,oui,Oui,A),
    points(P,O,R,non,Non,B),
    points(P,O,R,inconnu,Inconnus,U),
    Max is A+B+U, Max > 0,
    Note is max(0,round(100*(A-0.5*B)/Max)).

nb_signes(P,O,R,N) :-
    findall(S,(symptome(P,O,S,_),reponse(S,R,oui)),L), length(L,N).
