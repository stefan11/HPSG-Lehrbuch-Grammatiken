% -*- coding: utf-8; mode: trale-prolog -*-
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%   $RCSfile: constraints.pl,v $
%%  $Revision: 1.3 $
%%      $Date: 2006/02/26 18:08:12 $
%%     Author: Stefan Mueller (Stefan.Mueller@cl.uni-bremen.de)
%%    Purpose: Eine kleine Spielzeuggrammatik für die Lehre
%%   Language: Trale
%      System: TRALE 2.7.5 (release ) under Sicstus 3.10.1
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


:- multifile if/2.
:- discontiguous if/2.

:- multifile fun/1.
:- discontiguous fun/1.



% *****************************
%   list manipulation utilities
% *****************************



% append(+,+,-)
% This append assumes that the first or the third argument
% are known to be non_empty or empty lists. 
%

fun append(+,+,-).
append(X,Y,Z) if 
   when( (X=(e_list;ne_list);
          Z=(e_list;ne_list)) 
       , undelayed_append(X,Y,Z)
       ).

undelayed_append([],L,L) if true.
undelayed_append([H|T1],L,[H|T2]) if append(T1,L,T2).

% Wird für Dativpassiv gebraucht.
fun del(+,+,-).
del(X,Y,Z) if 
   when( (Y=(e_list;ne_list);
          Z=(e_list;ne_list)) 
       , undelayed_del(X,Y,Z)
       ).

undelayed_del(El,[El|L],L) if true.
undelayed_del(El,[H|T1],[H|T2]) if del(El,T1,T2).



% Argument raising must not enumerate splits of a known result list while
% the extracted verb's COMPS prefix is still unknown. The filler supplies it.

% „Dem Kind erzählen muss er das Märchen“ entstehen 21 h_comp-Kanten mit denselben Tochterkanten.
% Dadurch, dass „muss“ eine gesättigte VP haben will, ist die Stelligkeit der COMPS+SUBJ-Liste
% bekannt, denn sie darf nur „er“ und „das Märchen“ enthalten. Wenn auch wie oben auf das Ergebnis
% (Z) ein delay ist, löst das delay aus und wir bekommen alle möglichen Zerlegungen der Liste.
% append_known_prefix muss die zu verknüpfenden Argumente kennen: COMPS und SUBJ und die sind erst
% bekannt, wenn der Füller im Vorfeld bekannt ist. 02.10.2026

fun append_known_prefix(+,+,-).
append_known_prefix(X,Y,Z) if
  when(X=(e_list;ne_list),
       undelayed_append_known_prefix(X,Y,Z)).

undelayed_append_known_prefix([],L,L) if true.
undelayed_append_known_prefix([H|T1],L,[H|T2]) if
  append_known_prefix(T1,L,T2).


% Beschränkung, die alle RELS-Elemente sammelt.
fun collect_rels(+,-).
%collect_rels(Dtrs,Rels)

collect_rels(X,Y) if
  when( (X=(e_list;ne_list);
         Y=(e_list;ne_list)) 
       , undelayed_collect_rels(X,Y)
       ).



% Leere Liste, also keine Relationen
undelayed_collect_rels([],[]) if true.

% Rels1 sind die Relationen der ersten Tochter.
% Dtrs sind die restlichen Töchter.
% Für die Dtrs werden die Relationen in Rels2 zusammengesammelt.
% append verknüpft Rels1 und Rels2 zum Ergebnis Rels.
undelayed_collect_rels([rels:Rels1|Dtrs],Rels) if collect_rels(Dtrs,Rels2),
                                                  append(Rels1,Rels2,Rels).




% Es gibt nur zwei Fälle: eine oder zwei Töchter
%undelayed_collect_rels([rels:Rels],Rels) if true.
%undelayed_collect_rels([rels:Rels1,rels:Rels2],Rels) if append(Rels1,Rels2,Rels).



% Beschränkung, die alle HCONS-Elemente sammelt.
fun collect_hcons(+,-).
%collect_hcons(Dtrs,Hcons)

collect_hcons(X,Y) if
  when( (X=(e_list;ne_list);
         Y=(e_list;ne_list)) 
       , undelayed_collect_hcons(X,Y)
       ).


undelayed_collect_hcons([],[]) if true.
undelayed_collect_hcons([hcons:Hcons1|Dtrs],Hcons) if collect_hcons(Dtrs,Hcons2),
                                                               append(Hcons1,Hcons2,Hcons).




% Es gibt nur zwei Fälle: eine oder zwei Töchter
%undelayed_collect_hcons([hcons:Hcons],Hcons) if true.
%undelayed_collect_hcons([hcons:Hcons1,hcons:Hcons2],Hcons) if append(Hcons1,Hcons2,Hcons).



fun list_with_zero_or_one_element(-).
list_with_zero_or_one_element(X) if
  when( X=(e_list;ne_list)
      , undelayed_list_with_zero_or_one_element(X)
      ).
      
undelayed_list_with_zero_or_one_element([]) if true.
undelayed_list_with_zero_or_one_element([_]) if true.


/*
fun list_with_zero_or_one_element(-).
list_with_zero_or_one_element([]) if true.
list_with_zero_or_one_element([_]) if true.
*/


% Überprüfen, ob das zwei delays braucht. 01.06.2025
/*
fun last(+,-).
last(X,L) if
  when( X=(e_list;ne_list)
      , last2(X,L)
      ).

last2([H|T],L) if
  when( T=(e_list;ne_list)
      , undelayed_last([H|T],L)
      ).

undelayed_last([L],L)   if true.
undelayed_last(tl:T1,L) if last(T1,L).
*/

% arg_st:last_is(NP)
fun last(-,+).
last(X,L) if
  when( X=(e_list;ne_list)
      , undelayed_last(X,L)
      ).

undelayed_last([L],L)   if true.
undelayed_last(tl:T1,L) if last(T1,L).

% da:[last_of(List)]
fun last_of(+,-).
last_of(X,L) if
  when( X=(e_list;ne_list)
      , undelayed_last(X,L)
      ).

%undelayed_last([L],L)   if true.
%undelayed_last(tl:T1,L) if last(T1,L).



/*
fun block_subject(+,-,+).
block_subject([H|T],RestSubcat,Subj) if
   when( T=(e_list;ne_list)
       , undelayed_block_subject([H|T],RestSubcat,Subj)).


% this case does not arise, since all verbs have at least
% one element in their SUBCAT list. For raising verbs this is
% the embedded verb.
%undelayed_block_subject([],[],[]) if true.
% the list may contain only the embedded verb/verbal complex:
% daß gelacht werden (dürfen) kann


undelayed_block_subject([(SubjNP,
                          @np_str)],[],[SubjNP]) if true.
undelayed_block_subject([(Other,
                         @np_lex)],[Other],[]) if true.
undelayed_block_subject([(Other,
                          loc:cat:head:(@not(noun)))],[Other],[]) if true.

undelayed_block_subject([X|T1],[X|T2],Subj) if block_subject(T1,T2,Subj).
*/

% Das Subjekt ist die letzte NP mit strukturellem Kasus oder eine CP, die dahinter steht. Nach dem
% Subjekt dürfen nur NPen mit lexikalischem Kasus kommen. Diese bleiben in der Restliste:
%
% [NP_str]                   schlafen               -> Subj = [NP_str], Rest = []
% [NP_str, NP_ldat, NP_str]  schenken               -> Subj = [NP_str], Rest = [NP_str, NP_ldat]
% [NP_str, NP_ldat]          geschenkt (zu werden)  -> Subj = [NP_str], Rest = [NP_ldat]
% [NP_str, CP]               (mich) zu freuen       -> Subj = [CP],     Rest = [NP_str]
% [CP]                       geglaubt (zu werden)   -> Subj = [CP],     Rest = []
% [NP_ldat]                  geholfen (zu werden)   -> Subj = [],       Rest = [NP_ldat]
% [V]                        gelacht zu werden      -> Subj = [],       Rest = [V]
%
% Kopf und Kasus werden nur beobachtet, nicht festgelegt.
fun block_subject(+,-,+).
block_subject(Subcat,RestSubcat,Subj) if
   when( Subcat=(e_list;ne_list)
       , undelayed_block_subject(Subcat,RestSubcat,Subj)).

undelayed_block_subject([],[],[]) if true.
undelayed_block_subject([(H,arg:loc:cat:head:Head)|T],Rest,Subj) if
  (when(Head=noun,block_subject_case(H,T,Rest,Subj)),
   when(Head=comp,block_subject_str(T,H,T,Rest,Subj)),
   when(disjoint(Head,noun_or_comp),block_subject_next(H,T,Rest,Subj))).

block_subject_case((H,arg:loc:cat:head:case:case_type:Case),T,Rest,Subj) if
  (when(Case=lex,block_subject_next(H,T,Rest,Subj)),
   when(Case=str,block_subject_str(T,H,T,Rest,Subj))).

% Das Element H kann nicht das Subjekt sein und steht auch dann schon auf der Restliste,
% wenn die folgenden Argumente noch unbekannt sind.
block_subject_next(H,T,[H|Rest],Subj) if block_subject(T,Rest,Subj).

% H hat strukturellen Kasus oder ist eine CP: Folgen nur noch NPen mit lexikalischem Kasus, ist H das Subjekt.
block_subject_str(Following,H,T,Rest,Subj) if
  when(Following=(e_list;ne_list),undelayed_block_subject_str(Following,H,T,Rest,Subj)).

undelayed_block_subject_str([],H,T,T,[H]) if true.
undelayed_block_subject_str([arg:loc:cat:head:Head|Following],H,T,Rest,Subj) if
  (when(Head=(noun,case:case_type:lex),block_subject_str(Following,H,T,Rest,Subj)),
   when(Head=(noun,case:case_type:str),block_subject_next(H,T,Rest,Subj)),
   when(disjoint(Head,noun),block_subject_next(H,T,Rest,Subj))).


fun block_da(+,+,-).
block_da((DA,
          list_of_non_complex_forming_arguments),         % speed
                                                          % for auxiliaries like `haben', we do not know what the DA is, but we know that
                                                          % it is not complex forming
                                                          % without this constraint the da_blocking would
                                                          % block the embedded ppp_verb (cyclic structure), only to find out
                                                          % later that the DA of the embedded ppp_verb differs from the ppp_verb
         Argst,RedArgst) if
  append(RedArgst,DA,Argst).


% Remove only the PP inserted for this verb's DA. Inherited passive PPs stay.
% This is the inverse of the current add_optional_passive_pp_after_verb layout.
fun without_own_passive_pp(+,+,-).
without_own_passive_pp(DA,Comps,Rest) if
  when(DA=(e_list;ne_list),
       without_own_passive_pp_da(DA,Comps,Rest)).

without_own_passive_pp_da([],Comps,Comps) if true.
without_own_passive_pp_da([arg:loc:cont:ind:Ind],Comps,Rest) if
  when(Comps=(e_list;ne_list),
       without_own_passive_pp_first(Ind,Comps,Rest)).

% Coordination can have removed the optional PP already. Keep a closed empty
% COMPS list, or an ordinary argument prefix, instead of leaving the result open.
without_own_passive_pp_first(_,[],[]) if true.
without_own_passive_pp_first(Ind,[H|T],Rest) if
  when(H=arg:loc:cat:head:(verb;part;prep;noun_or_comp;adj_or_participle;det;coord;relativizer;adv),
       without_own_passive_pp_head(Ind,H,T,Rest)).

without_own_passive_pp_head(Ind,
  (raised:minus,
   realized:plus,
   @optional_passive_pp(Ind),
   arg:loc:cat:(spr:[],comps:[])),Rest,Rest) if true.

without_own_passive_pp_head(Ind,
  (H,arg:loc:cat:head:(verb;part)),
  [(raised:minus,
    realized:plus,
    @optional_passive_pp(Ind),
    arg:loc:cat:(spr:[],comps:[]))|Rest],
  [H|Rest]) if true.

without_own_passive_pp_head(_,H,T,[H|T]) if
  H=arg:loc:cat:head:(@not(verb),@not(part),@not(prep)).

% Preserve the lexical governor's fixed argument suffix for LP observation.
% This has exactly the ordinary append result. The runtime certificate only
% records the separate matrix and attracted lists on the selected SYNSEM.
% It adds no grammar feature and unifies no independent governor contexts.
fun append_matrix_arguments(+,+,+,-).
append_matrix_arguments(Embedded,Attracted,Own,Result) if
 (append(Attracted,Own,Result),
  prolog(lp_argument_origins:record(Embedded,Own,Attracted))).
