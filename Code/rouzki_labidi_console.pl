:- encoding(utf8).
% Elias Rouzki et Mohamed Labidi | Fondements avancés de l’IA

:- ensure_loaded(rouzki_labidi_inference).
:- ensure_loaded(rouzki_labidi_recommandations).
:- use_module(library(readutil)).

libelle(X,T) :- atomic_list_concat(Mots,'_',X), atomic_list_concat(Mots,' ',T).

% Lecture ligne par ligne : aucun point final requis.
lire(T) :-
    flush_output, read_line_to_string(user_input,S),
    (S==end_of_file -> throw(fin_session) ; true),
    normalize_space(string(A),S), string_lower(A,T),
    (T=="q" -> throw(fin_session) ; true).

choix(Titre,L,X) :-
    format('~n~s~n',[Titre]),
    forall(nth1(I,L,A),(libelle(A,T),format('  ~d. ~a~n',[I,T]))),
    repeat, write('Numéro > '), lire(S),
    (number_string(N,S),integer(N),N>0,nth1(N,L,X)
    -> ! ; writeln("Numéro invalide."),fail).

valeur("oui",oui).
valeur("o",oui).
valeur("non",non).
valeur("n",non).
valeur("?",inconnu).
valeur("",inconnu).
valeur("inconnu",inconnu).

demander(K,K-V) :-
    libelle(K,T), repeat,
    format('  ~a ? [o/n/?] > ',[T]), lire(S),
    (valeur(S,V) -> ! ; writeln("Répondre par o, n ou ?."),fail).

question_contexte(St,K,K-V) :-
    (contexte(St,K,V) -> libelle(K,T),format('  ~a : oui (stade)~n',[T])
    ; demander(K,K-V)).

liste(Titre,L) :-
    format('~s',[Titre]),
    (L=[] -> write(' —') ;
     forall(member(S-W,L),(libelle(S,T),format(' ~a (~d)',[T,W])))),nl.

afficher(resultat(P,N,_,Y,D,I)) :-
    libelle(P,T), probleme(P,Cat), libelle(Cat,Type),
    format('~n~a | ~a | concordance ~d %~n',[T,Type,N]),
    liste("Confirmés :",Y), liste("Absents :",D), liste("Inconnus :",I),
    fiche(P,Cycle,Obs,_,_,_,_),
    format('Mécanisme : ~s~nÀ vérifier : ~s~n',[Cycle,Obs]).

orientation(Ps) :-
    forall(member(P,Ps),(fiche(P,_,Obs,_,_,_,_),libelle(P,T),
                       format('  ~a — ~s~n',[T,Obs]))),
    writeln("Faire examiner un échantillon par un laboratoire ou un agronome avant traitement.").

bilan(insuffisant,[],Ps,_) :-
    writeln("Aucun signe spécifique confirmé. Informations insuffisantes."),orientation(Ps).
bilan(incertain,L,Ps,_) :-
    writeln("Diagnostic incertain. Comparer les pistes avant toute intervention."),
    maplist(afficher,L),orientation(Ps).
bilan(probable,[R|Rs],_,Mode) :-
    writeln("Hypothèse principale"),afficher(R), R=resultat(P,_,_,_,_,_),
    plan(P,Mode,A,C,Pr),
    format('~nPlan indicatif (~a)~nAction : ~s~nConseil : ~s~nPrévention : ~s~n',[Mode,A,C,Pr]),
    precautions(P,Mode),
    (Rs=[] -> true ; writeln("Autres hypothèses moins concordantes"),maplist(afficher,Rs)).

consultation :-
    findall(C,culture(C,_),Cultures), choix("Culture",Cultures,C),
    setof(O,P^candidat(C,O,P),Organes),
    choix("Organe atteint",[autre|Organes],O),
    (O==autre -> hors_domaine ;
     setof(F,P^piste(C,O,F,P),Fs),
     choix("Symptôme principal",[autre|Fs],F),
     (F==autre -> hors_domaine ; interroger(C,O,F))).

hors_domaine :-
    writeln("Cas hors du domaine couvert. Demander une expertise agronomique.").

interroger(C,O,F) :-
    choix("Mode de production",[biologique,conventionnel],Mode),
    choix("Saison",[printemps,ete,automne,hiver,inconnu],Saison),
    choix("Stade",[semis,croissance,floraison,fructification,maturation,inconnu],St),
    selection(C,O,F,Ps), questions(Ps,O,Ss,Cs),
    writeln("Signes observés sur la plante"), maplist(demander,Ss,Signes),
    ordonner(Saison,Cs,Ordre), writeln("Conditions récentes et contexte"),
    maplist(question_contexte(St),Ordre,Env), append(Signes,Env,R),
    diagnostic(C,O,F,R,Etat,L),
    format('~n--- ~a / ~a / ~a / ~a / ~a ---~n',[C,O,F,Saison,St]),
    bilan(Etat,L,Ps,Mode).

demarrer :-
    writeln("DIAGNOSTIC DES CULTURES | Rouzki et Labidi"),
    writeln("Aide pédagogique. Les scores ne sont pas des probabilités. q pour quitter."),
    catch(boucle,fin_session,true),writeln("Fin de session.").

boucle :-
    once(consultation), choix("Suite",[nouvelle_consultation,quitter],Suite),
    (Suite==quitter -> true ; boucle).
