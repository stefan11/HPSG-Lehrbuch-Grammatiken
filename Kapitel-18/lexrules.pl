% -*- coding: utf-8; mode: trale-prolog -*-
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%   $RCSfile: lexrules.pl,v $
%%  $Revision: 1.19 $
%%      $Date: 2007/09/12 14:57:26 $
%%     Author: Stefan Mueller (Stefan.Mueller@cl.uni-bremen.de)
%%    Purpose: Eine kleine Spielzeuggrammatik für die Lehre
%%   Language: Trale
%      System: TRALE 2.7.5 (release ) under Sicstus 3.12.0
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

:- multifile if/2.
:- discontiguous if/2.
:- multifile fun/1.
:- discontiguous fun/1.
:- multifile ':='/2.
:- discontiguous ':='/2.
:- multifile lex_rule/2.
:- discontiguous lex_rule/2.
:- multifile '*>'/2.
:- discontiguous '*>'/2.

:- lex_rule_depth(5).


/*

verb_movement_lr *>
( %complex_word
  %optionally_coherent_word
  synsem:(loc:cat:(head:(verb,
                         subj:Subj),
                   comps:hd:loc:cat:head:dsl:Loc),
          nonloc:Nonloc,
          trace:Trace,
          lex:Lex),
  inf_marking:Zu,
  dtrs:[( word,
          synsem:(loc:(Loc,
                       cat:head:(verb,
                                 subj:Subj,
                                 initial:minus)),
                  nonloc:Nonloc,
                  trace:Trace,
                  lex:Lex),
          inf_marking:Zu)]).


verb_initial_lr *>
( %verb_movement_lr
  %complementizer_like_word
  synsem:loc:cat:head:(vform:fin,
                       subj:[]),
  dtrs:[ synsem:loc:cat:head:vform:fin ]).


% Sätze mit Verb in Erststellung können Imperativsätze oder auch Interrogativsätze sein.
% Die beiden folgenden Sätze unterscheiden sich nur hinsichtlich ihrer Flexion:
%
%     Gib   Du mir das Buch!
%     Gibst Du mir das Buch?
%
% Die genaue Auflösung der Relation erfolgt erst in der Grammatik für Kapitel 16,
% da dort erst eine Morphologiekomponente eingeführt wird.

% Konditionalsätze werden ignoriert.


(verb_initial_lr,
 synsem:loc:cat:comps:[nonloc:slash:[]])      *> synsem:loc:cont:nucleus:imperative_or_interrogative.

% Hier spielt das Element in SLASH eine entscheidende Rolle.
% Ist es eine Interrogativphrase, muß ein entsprechender Operator angenommen
% werden. Da die vorliegende Grammatik keine Interrogativpronomina enthält,
% wird die Fallunterscheidung nicht gemacht.

% Er gibt ihm das Buch.
% Jetzt gib mir schon das Buch!
(verb_initial_lr,
 synsem:loc:cat:comps:[nonloc:slash:ne_list]) *> synsem:loc:cont:nucleus:assertion_or_imperative.

% pres_imp = imp in der kombinerten Tense-Modus-Hierarchie
(s_type,
 arg3:pres_imp) *> imperative.

(s_type,
 arg3:ind_conj) *> assertion_or_interrogative.


verb_initial_lr lex_rule
  Dtr
**>
( verb_initial_lr,
  dtrs:[Dtr])
morphs
  X becomes X.

*/

infl_lr *>
  (dtr:infl:fk:FK,
   affix:fk:FK).


% Nomina und Verben haben morphophonologische Merkmale,
% die mit dem Affix übereinstimmen müssen.
n_v_infl_lr *>
  (%infl_lr,
   dtr:infl:morphophon:Morphophon,
   affix:morphophon:Morphophon).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Flexionsregel für finite Verben

relational_lr *>
( %relational_lr & cannonical_complex_word.
  rels:tl:Rels,
  hcons:HCons,
  dtr:(rels:Rels,
       hcons:HCons)).

relational_two_rels_lr *>
( %relational_lr & cannonical_complex_word.
  rels:tl:tl:Rels,
  hcons:HCons,
  dtr:(rels:Rels,
       hcons:HCons)).


fin_verb_infl_lr *>
( %relational_lr & cannonical_complex_word.
  synsem:(loc:(cat:(head:(verb,
                          initial:minus,
                          dsl:DSL,
                          subj:[],
                          vform:fin),
                    da:[],      % schließt Kombination von von-Phrase mit finiten Verben aus.
                    spr:Spr,
                    comps:Comps,
                    arg_st:ArgSt),
               cont:(ltop:TenseLTop,
                     ind:Event,
                     aktionsart:Aktionsart)),
          nonloc:Nonloc,
          trace:Trace,
          lex:Lex,
          v2:V2),
  rels:[(%temo,
         lbl:TenseLTop,
         arg0:Event,
         arg3:LTop)|Rels],
  hcons:HCons,
  inf_marking:minus,
  dtr:( stem,
          synsem:(loc:(cat:(head:(vform:fin,
                                  initial:minus,
                                  dsl:DSL),
                            spr:Spr,
                            comps:Comps,
                            arg_st:ArgSt),
                       cont:(ltop:LTop,
                             ind:Event,
                             aktionsart:Aktionsart)),
                  nonloc:Nonloc,
                  trace:Trace,
                  lex:Lex,
                  v2:V2),
          rels:Rels,
          hcons:HCons)).

% Private Chapter-17 trial. The verb-initial rule already requires a
% non-raised COMPS list on its finite input. Supply that information at finite
% inflection, before a trace borrows the frame. Local case can then be assigned
% while the frame is being built. Extraction still uses the TRACE/SLASH values.
% Full lexicon, generation restricted to the input word forms, same filters:
% "Er zwingt ihn, den Aufsatz zu lesen." keeps all 8 outputs, with zero residues;
% chart size 717 -> 240, one CPU timing pair 17.82 -> 4.95 seconds.
% Deeper embedding, long-passive and adjectival-participle probes retain their
% output lists. The regular-vocabulary zwingen run still reaches its 120-second
% test limit, so this trial does not establish completion of that larger search.
fin_verb_infl_lr *>
  synsem:loc:cat:comps:list_of_non_raised_arguments.

reg_fin_verb_infl_lr *>
( %fin_verb_infl_lr,
  %n_v_infl_lr,
  synsem:loc:cat:arg_st:subj_verb_agreement(Per,Num),
  rels:hd:TeMo,
  affix:(verb_i_suffix,
         per:Per,
         num:Num,
         temo:TeMo)).


(reg_fin_verb_infl_lr,
 affix:temo:ind_conj) *> synsem:loc:cont:ind:mode:assertion_or_interrogative. % not imperative


% Untertypen sind die irreg_fin_verb_infl_lr und irreg_bse_or_inf_verb_infl_lr
irreg_infl_lr *>
 (phon:Phon,
  dtr:phon:Phon).


fin_verb_infl_lr lex_rule
( stem,
  infl:v_stems:VStems,
  Dtr
) 
 **>
( reg_fin_verb_infl_lr,
%  phon:[a_ lacht],
  dtr:Dtr,
  affix:(Affix,
         fin_verb_i_suffix,
         phon:[(a_ AffixPhon)]))
if get_irreg_v_stem(Affix,VStems,a_ IStem) 
morphs
  X becomes (X,AffixPhon) when IStem = none,
  X becomes (IStem,AffixPhon).

non_relational_lr *>
  (synsem:loc:cont:Cont,
   rels:Rels,
   hcons:HCons,
   dtr:(synsem:loc:cont:Cont,
        rels:Rels,
        hcons:HCons)).


% Der Ersatzinfinitiv hat eine VFORM (ppp), die vom Input (bse) abweicht.
non_fin_verb_infl_lr *> 
 (%non_relational_lr
  synsem:(loc:cat:(head:(verb,
                         initial:(Initial,
                                  minus),
     %                    vform:VForm,
                         aux:Aux,
                         auxf:AuxF,
                         mod:Mod,
                         dsl:none, % für die zyklische Verbspur
                         flip:Flip),
                   da:DA,
                   spr:Spr),
          nonloc:Nonloc,
          lex:Lex,
          trace:Trace),
  dtr:(stem,
       synsem:(loc:cat:(head:(verb,
                              initial:Initial,
%                              vform:VForm,
                              aux:Aux,
                              auxf:AuxF,
                              mod:Mod,
                              flip:Flip),
                        da:DA,
                        spr:Spr),
               nonloc:Nonloc,
               lex:Lex,
               trace:Trace)) ).

reg_non_fin_verb_infl_lr *> 
 (%non_relational_lr
  synsem:loc:cat:head:vform:VForm,
  dtr:synsem:loc:cat:head:vform:VForm).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Flexionsregel für Infinitive und Partizipien.
% Das Subjekt wird unter SUBJ repräsentiert.
% COMPS ist mit de rverkürzten ARG-ST identisch.
% Infinitive blocken das Subjekt, Partizipien das DA.

% ARG-ST is copied over, the ARP applies.
% Könnte im ARP gemacht werden, wenn da richtig geguckt wird, was das Subjekt ist.
bse_or_inf_verb_infl_lr *> 
 (%cannonical_complex_word & non_fin_verb_infl_lr
  synsem:loc:cat:(head:subj:Subj,
                  comps:block_subject(NewArgSt,Subj),
                  arg_st:(NewArgSt,
                          add_optional_passive_pp_after_verb(DA,ArgSt))),
  dtr:synsem:loc:cat:(da:DA,
                      arg_st:ArgSt)).


reg_bse_or_inf_verb_infl_lr *>
 (%bse_or_inf_verb_infl_lr,
  %n_v_infl_lr,
  affix:(verb_i_suffix,
         per:first,
         num:pl,
         temo:pres_ind)).

bse_verb_infl_lr *>
 (%bse_or_inf_verb_infl_lr
  synsem:loc:cat:head:vform:bse,
  inf_marking:minus).


% Infinitive sind fast identisch. Das Ergebniszeichen ist aber vom
% Type zu_word. Dieser kann in keiner Grammatikregel vorkommen, außer
% in einer Regel, die `zu' mit dem Wort kombiniert.
inf_verb_infl_lr *>
 (%bse_or_inf_verb_infl_lr
  synsem:loc:cat:head:vform:inf,
  inf_marking:plus).

ppp_verb_infl_lr *>
 (%non_fin_verb_infl_lr & noncannonical_complex_word.
  synsem:loc:cat:head:vform:ppp,
  inf_marking:minus).

bse_verb_infl_lr lex_rule
  Dtr
 **>
( reg_bse_verb_infl_lr,
  dtr:Dtr,
  affix:phon:[(a_ AffixPhon)])
morphs
  X becomes (X,AffixPhon).

inf_verb_infl_lr lex_rule
  Dtr
 **>
( reg_inf_verb_infl_lr,
  dtr:Dtr,
  affix:phon:[(a_ AffixPhon)])
morphs
  X becomes (X,AffixPhon).


% Zustandspassiv mit von-PP:
% Seine dunkelbraunen Haare waren vom Wind zerzaust (Müller, 2002: 130)
% Der Energieverschwendung war durch dicke Isolierung vorgebeugt.

ppp_verb_infl_lr *>
( % non_fin_verb_infl_lr & noncannonical_complex_word
  % ARP wird nicht angewendet. SUBJ ist nicht auf der ARG-ST-Liste.
  synsem:loc:cat:(head:subj:participle_raising_slot(DA),
                  da:DA,
                  comps:Comps,
                  arg_st:(Comps,
                          add_optional_passive_pp_after_verb(DA,block_da(DA,ArgSt)))),
  dtr:synsem:loc:cat:arg_st:ArgSt).

% Das schließt die Partizipformen von perfect haben aus, denn die sind als not_ppp spezifiziert.
ppp_verb_infl_lr *>
 (synsem:loc:cat:head:vform:VForm,
  dtr:synsem:loc:cat:head:vform:VForm).

fun add_optional_passive_pp_after_verb(+,+,-).
add_optional_passive_pp_after_verb(DA,List,Result) if
  when(List=(e_list;ne_list),
       passive_pp_list(DA,List,Result)).

%passive_pp_list(DA,[],Result) if
%   add_optional_passive_pp(DA,Result).

% After DA blocking, an empty argument list identifies a simple one-place
% verb. Require an agentive referent only when its optional passive PP is
% available for overt realization at the original lexical slot (minus).
% Example: "Von den Schneeflocken wurde getanzt" is excluded. An omitted PP
% remains compatible with "Die Schneeflocken haben getanzt". Raising preserves
% the PP's ARG, so the requirement also applies to a raised overt PP.
% This check covers the empty-list case; particle arguments require a separate
% extension.
% Bei einstelligen verben ist die von-PP nur mit belebten NPen möglich (Kaufmann, 1995):
%
%   dass von allen Gästen getanzt wurde
% * dass von den Schneeflocken getanzt wurde
%
%   Auf der Party tanzten viele Gäste
%   Auf der Party wurde (von vielen Gästen) getanzt
%   Vor dem Fenster tanzten Schneeflocken
% * Vor dem Fenster wurde (von Schneeflocken) getanzt
%
%
passive_pp_list(DA,[],Result) if
  (add_optional_passive_pp(DA,Result),
   when(Result=(ne_list,hd:realized:minus),
        Result=hd:arg:loc:cont:ind:sort:agentive)).


passive_pp_list(DA,[H|T],Result) if
  when(H=arg:loc:cat:head:(verb;adj;adv;noun_or_comp;prep;part),
       passive_pp_head(DA,H,T,Result)).

% Die ARG-ST-Liste ist leer. Es wird PP angehängt, oder nicht.
%undelayed_add_optional_passive_pp_after_verb(DA,[],Result) if
%  add_optional_passive_pp(DA,Result).

% Wenn das erste Argument ein Verb ist, füge die PP direkt nach diesem Verb ein.
passive_pp_head(DA,(VerbArg,
                    arg:loc:cat:head:(verb;part)),T,Result) if
  add_optional_passive_pp(DA,PPList),
  append([VerbArg|PPList],T,Result).

% Wenn es kein Verb ist, füge die PP vorne an, wenn es eine gibt.
passive_pp_head(DA,(NoVerbArg,
                    arg:loc:cat:head:(adj;adv;comp;noun;prep)),T,Result) if 
  add_optional_passive_pp(DA,PPList),
  append(PPList,[NoVerbArg|T],Result).


fun add_optional_passive_pp(+,-).
add_optional_passive_pp(DA,List) if
  when( (DA=(e_list;ne_list)),
         undelayed_add_optional_passive_pp(DA,List) ).

undelayed_add_optional_passive_pp([],[]) if true.
% Close the valence of a PP omitted at its original lexical slot.
% An overt PP uses a minus slot and retains its own valence.
undelayed_add_optional_passive_pp([arg:loc:cont:ind:Ind],
                                 [(PP,
                                   @optional_passive_pp(Ind))]) if
  when(PP=realized:plus,
       PP=arg:(wclass:weight_0,
               loc:cat:(spr:[],
                        comps:[]))).


ppp_verb_infl_lr lex_rule
  (infl:(v_stems:part:(a_ IStem),
         bet1:Bet),
   Dtr)
  **>
( reg_ppp_verb_infl_lr,
  dtr:Dtr,
  affix:(ppp_verb_i_suffix,
         phon:[(a_ Suff)]))
if
   (get_prefix(Bet,Ge),
    Ge=(a_ GeP))
morphs
  X becomes (GeP,X,Suff) when IStem = none,
  X becomes (GeP,IStem,Suff).


fun list_of_blocked_arguments(-).
list_of_blocked_arguments(L) if
   when( (L=(e_list;ne_list)),
         undelayed_list_of_blocked_arguments(L) ).

undelayed_list_of_blocked_arguments([]) if true.
undelayed_list_of_blocked_arguments([@blocked_np_ref|T]) if
   list_of_blocked_arguments(T).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% Pränominale Partizipien (`geliebte' und `zu lesende')
%
%
%
part_derivation_lr *>
 (%derived_stem & isect_modifier
  synsem:(loc:cat:head:(attr_participle,         % kann nicht prädikativ genutzt werden,
                                                 % dafür sollte es eine prinzipiellere Erklärung geben.
                        subj:[@pro_np_str]),     % ist str: * der gegraute Mann
          nonloc:Nonloc,
          lex:Lex,
          trace:Trace),
  inf_marking:Zu,
  dtr:(word,
       synsem:(loc:cat:head:(verb,
                             flip:minus % schließt Ersatzinfinitive aus * `wollene' statt `gewollte'
                            ),    
               nonloc:Nonloc,
               lex:Lex,
               trace:Trace),
       inf_marking:Zu)).

% Die Partikel wird als letztes mit dem Verb/Adjektiv kombiniert.
% Da bei den adjektivischen Partizipien zwischendurch ein Wort gebildet wird,
% könnte auch eine Form mit Partikel (angelacht, anlachen, anzulachen) verwendet werden,
% so dass die folgenden Formen mehrdeutig wären.
%
% das angelachte Kind
% das den Affen anlachende Kind (Ist ohnehin ausgeschlossen, weil bse_part_lr auf dtr:dtr zugreift und da die Partikelverbregel dtrs hat.)
% der anzulachende Affe
(part_derivation_lr,
 synsem:loc:cat:arg_st:hd:arg:loc:cat:head:part) *>
 synsem:loc:cat:arg_st:hd:realized:minus.


% Das gilt nicht für inf_part_... weil der sowohl modal als auch Tempus-Semantik einführt.
bse_or_ppp_part_derivation_lr *>
 (%derived_stem & isect_modifier & relational_lr
  rels:hd:(arg0:Ind,
           arg3:VLTop),
  dtr:synsem:loc:cont:(ltop:VLTop,
                       ind:Ind)).

% der von allen zu lesende Aufsatz
% der von allen gelesene Aufsatz
inf_or_ppp_part_derivation_lr *>
 (%part_derivation_lr
  synsem:loc:cat:da:(raise(DA),
                     list_of_blocked_arguments),
  dtr:synsem:loc:cat:da:DA). 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Partizip II
%
% geliebt (V) -> geliebt (A)
%
% DA ist verfügbar für von-PP
%
% der von allen geliebte Affe
%
% Flexionsregel erzeugt dann: geliebt (A) -> geliebte
%
ppp_part_derivation_lr *>
 (%inf_or_ppp_part_derivation_lr & non_relational_lr
  inf_marking:Zu,
  dtr: (synsem:loc:cat:head:(%aux:minus, % der gelesen gewesene Aufsatz
                             vform:ppp),
           inf_marking:Zu)).

ppp_part_derivation_lr *>
  (%part_derivation_lr & non_relational_lr
   synsem:loc:cat:arg_st:ArgSt,   % unveränderte ARG-ST muss nicht angehoben werden.
   dtr:synsem:loc:cat:arg_st:ArgSt).

ppp_part_derivation_lr *>
   rels:hd:past_ind.

ppp_part_derivation_lr lex_rule
  Dtr
 **>
( ppp_part_derivation_lr,
  dtr:Dtr
  )
morphs
  X becomes X when
  (X \= [g,e,h,a,b,t],
   X \= [w,o,r,d,e,n]). % das gelesen wordene Buch



% * der zu gelingende Aufsatz
% der zu lesende Aufsatz
% Der Mann bekommt ein Märchen erzählt.
% ?? der ein Märchen erzählt bekommende Mann Partizip I vielleicht
% * das erzählt zu bekommende Märchen        mit zu niemals
% Der Roman ist zu lesen.
% der zu lesende Roman = der Roman, der zu lesen ist,
% der Mann hat den Roman zu lesen
% * der zu lesen zu habende Roman
% Er erzählt ihr einen Roman.
% Sie bekommt einen Roman erzählt.
% * der erzählt zu bekommende Roman
% * der zu lesen zu seiende Roman
inf_part_derivation_lr *>
 (%inf_or_ppp_part_derivation_lr & relational_two_rels_lr
  dtr:synsem:loc:cat:head:(aux:minus,
                           vform:inf)).

inf_part_derivation_lr *>
 (rels:[(pres_ind,
         arg0:Ind,
         arg3:ModalLTop),
        (dürfen_können_müssen_sollen_rel,
         lbl:ModalLTop,
         arg0:Ind,
         %arg1:SubjInd,
         arg3:VLTop)|Rels],
  dtr:(synsem:loc:(%cat:head:subj:hd:arg:loc:cont:ind:SubjInd,
                   cont:ltop:VLTop),
       rels:Rels)).

       
% der zu lesende Aufsatz
inf_part_derivation_lr *>
  (%inf_or_ppp_part_derivation_lr & relational_lr
   synsem:loc:cat:arg_st:raise(ArgSt), % Die Elemente auf COMPS gehören ja zu einem (zu)
                                                % Infinitiv. Wenn wir die einfach übernehmen
                                                % würden, wären sie teil einer größeren ARG-ST und würden dort anderen Kasus bekommen.
   dtr:synsem:loc:cat:comps:ArgSt).

% der den Aufsatz lesende Affe
bse_part_derivation_lr *>
  (%part_derivation_lr & non_relational_lr
   synsem:loc:cat:(da:[],
                   arg_st:raise(ArgSt)), % Die Elemente auf COMPS gehören ja zu einem (zu)
                                                % Infinitiv. Wenn wir die einfach übernehmen
                                                % würden, wären sie Teil einer größeren ARG-ST und würden dort anderen Kasus bekommen.
      
   % Die dtr:dtr-Sache war Codex' Idee. Das ist nicht lokal, also eigentlich nicht üblich.  Aber im
   % vorigen Ableitungsschritt wird die optionale PP ergänzt. Das wäre zwar nicht falsch, denn
   % doppelte Benutzung von Quantoren wird von Utool erkannt, aber es ist trotzdem syntaktisch
   % unsinnig für die aktiven Partizipiel eine von-PP auf der liste zu haben. Das betrifft wirklich
   % nur das Partizip mit -d ohne zu. ge-Partizip und zu-Form können mit von-PP vorkommen. St. Mü. 17.10.2026
   dtr:dtr:synsem:loc:cat:arg_st:ArgSt,
   dtr:synsem:loc:cat:(da:DA,
                       arg_st:InfArgSt))
  goal own_passive_pp_not_raised(DA,InfArgSt).

% Nur die zusätzlich eingefügte eigene von-PP wird hier nicht angehoben.
% Ohne DA gibt es diese PP nicht; dann bleibt die ganze Liste unverändert.
own_passive_pp_not_raised(DA,List) if
  when(DA=(e_list;ne_list),own_passive_pp_not_raised_da(DA,List)).
own_passive_pp_not_raised_da([],_List) if true.
own_passive_pp_not_raised_da([_|_],[H|T]) if
  when(H=arg:loc:cat:head:(verb;adj;adv;comp;noun;prep;part),
       own_passive_pp_not_raised_head(H,T)).
% Bei verbalem ersten Argument ist die eigene PP das zweite Argument.
% REALIZED+ -> Das schließt auch die COMPS- und SPR-Liste.
own_passive_pp_not_raised_head(arg:loc:cat:head:(verb;part),[(raised:minus,
                                                              realized:plus)|_]) if true.
% Sonst steht die eigene PP am Anfang der Liste.
own_passive_pp_not_raised_head((raised:minus,
                                realized:plus, 
                                arg:loc:cat:head:(adj;adv;comp;noun;prep)),_) if true.

% der das Buch lesende Mann = der Mann, der das Buch liest
bse_part_derivation_lr *>
 rels:hd:pres_ind.


inf_part_derivation_lr lex_rule
  Dtr
 **>
( inf_part_derivation_lr,
  dtr:Dtr
  )
morphs
  sein becomes seiend,
  X becomes (X,d).


% der das Buch lesende Mann
bse_part_derivation_lr *>
 (%part_derivation_lr & non_relational_lr
  dtr:synsem:loc:cat:head:vform:bse).

bse_part_derivation_lr lex_rule
  Dtr
 **>
( bse_part_derivation_lr,
  dtr:Dtr
  )
morphs
  %sein becomes seiend, 
  X becomes (X,d) when
  % das gelesen seiende Buch
  X \= [s,e,i,n].
   % Futur ist ausgeschlossen, weil es nur finites "werden" gibt.
   % das ein Lied singen werdende Kind
   % X \= [w,e,r,d,e,n]


% for islands 
non_move_synsem :=
  (nonloc:(slash:[],
           rel:[])).

fun list_of_non_move_arguments(-).
list_of_non_move_arguments(L) if
   when( (L=(e_list;ne_list)),
         undelayed_list_of_non_move_arguments(L) ).

undelayed_list_of_non_move_arguments([]) if true.
undelayed_list_of_non_move_arguments([arg: @non_move_synsem|T]) if
   list_of_non_move_arguments(T).


% Es muss ein Subjekt geben und es muss referentiell sein. Ansonsten können die Adjektive nicht attributiv genutzt werden.
% weil offen ist
% weil es laut ist
% weil mir schlecht ist
attr_adj_infl_lr *>
(%infl_lr & non_relational_lr & spr_saturated_le & cannonical_complex_word
 synsem:(loc:cat:(head:(Head,
                        mod:(@nbar(Ind),
                             loc:cat:spr:[arg:loc:cat:head:(case:morph_case:Case,
                                                            gen:Genus,
                                                            num:Num,
                                                            dtype:DType)]),
                        subj:[@pro_np(Ind)]),
                  arg_st:(ArgSt,
                          list_of_non_raised_arguments,
                          list_of_non_move_arguments)), % aus dem pränominalen Bereich kann nichts extrahiert werden
                                                        % Relativpronomina sind hier ebenfalls nicht möglich.
         nonloc:Nonloc,
         lex:Lex,
         trace:Trace),
 inf_marking:Zu,
 affix:(attr_adj_i_suffix,
        dtype:DType,
        num:Num,
        gen:Genus,
        morph_case:Case),
 dtr:(synsem:(loc:cat:(head:Head,
                       arg_st:ArgSt),
              nonloc:Nonloc,
              lex:Lex,
              trace:Trace),
      inf_marking:Zu)).


attr_adj_infl_lr lex_rule
 Dtr
**>
(attr_adj_infl_lr,
 dtr:Dtr,
 affix:phon:[(a_ Suffix)])
morphs
  X becomes (X,Suffix).


/*

isect_attr_adj_infl_lr *>
  (synsem:loc:cont:nucleus:restr:hd:Cont,
   dtrs:[synsem:loc:cont:nucleus:(@not(psoa_rel),
                                  Cont)]).

scopal_attr_adj_infl_lr *>
  (synsem:loc:cont:nucleus:restr:[Cont],
   dtrs:[synsem:loc:cont:nucleus:(psoa_rel,
                                  Cont)]).

*/

/*

prd_adj_infl_lr *>
(%complex_word,
 synsem:(loc:(cat:(head:(Head,
                         mod:none,
                         prd:plus),
                   subcat:Subcat),
              cont:Cont),
         nonloc:Nonloc,
         lex:Lex,
         trace:Trace),
 inf_marking:Zu,
 dtrs:[(stem,
        synsem:(loc:(cat:(head:(Head,
                                adj),
                          subcat:Subcat),
                     cont:Cont),
                nonloc:Nonloc,
                lex:Lex,
                trace:Trace),
        inf_marking:Zu)]
 ).

prd_adj_infl_lr lex_rule
  Dtr
 **>
( prd_adj_infl_lr,
  dtrs:[Dtr])
morphs
  X becomes X.
*/



transparent_particle_verb_lr *>
(%stem,
 synsem:(loc:(cat:(head:Head,
                   da:DA,
                   spr:Spr,
                   % Die neue Partikel steht hinter den bereits vorhandenen, denn das erste
                   % Element wird zuerst mit dem Verb kombiniert: [vor [los lachen]].
                   arg_st:append(Particles,
                                 [(@argument,
                                   arg:(loc:(cat:(head:(part,
                                                        subj:ParticleSubj,
                                                        mod:InputSynsem),
                                                  comps:ParticleComps),
                                             cont:ParticleCont),
                                        lex:plus))
                                 |append(append(ParticleComps,ParticleSubj),Args)])),
              cont:ParticleCont),
                   % nucleus:non_psoa_rel\)\),        % Diese Beschränkung ist nur aus technischen Gründen hier.
                                       % Sie sorgt dafür, daß die Adjektivflexionsregel für skopale
                                       % Adjektive nicht angewendet wird. Die Information über den
                                       % semantischen Beitrag ist in der Grammatik erst nach der Kombination
                                       % mit der Verbpartikel bekannt, aber das Adjektiv wird vorher gebildet,
                                       % ohne mit irgendwelchen Partikeln kompatibel zu sein, ist also unnütz.
                                       %
                                       % Das Laden hat sich von 3 min 11 sec auf  2 min 38 sec verkürzt.
                                       % Statt 3410 Lexikoneinheiten wurden nur 3298 erzeugt.
        
         nonloc:Nonloc,
         lex:Lex,
         trace:Trace),
 rels:Rels,
 hcons:HCons,
 inf_marking:Zu,
 infl:Infl,
 dtr:(stem,
      synsem:(InputSynsem,
              loc:cat:(head:(Head,
                             verb),
                       da:DA,
                       spr:Spr,
                       arg_st:append((Particles,
                                      list_of_complex_forming_arguments),
                                     (Args,
                                      ne_list,
                                      list_of_nominal_arguments))
                                               % Die Eingabe kann bereits Partikeln enthalten
                                               % (vorvorschlafen, losvorlachen). Wie viele Argumente das
                                               % Verb haben darf, legen die Partikeln über MOD fest.
                                               % Die Iteration wird nur durch lex_rule_depth begrenzt.
                        ),
                nonloc:Nonloc,
                lex:Lex,
                trace:Trace),
        rels:Rels,
        hcons:HCons,
        inf_marking:Zu,
        infl:Infl)
 ).


% Schließt Hilfsverben, Modalverben, Kontrollverben usw. aus.
fun list_of_nominal_arguments(-).
list_of_nominal_arguments(L) if
   when( (L=(e_list;ne_list)),
         undelayed_list_of_nominal_arguments(L) ).

undelayed_list_of_nominal_arguments([]) if true.
undelayed_list_of_nominal_arguments([arg:loc:cat:head:noun|T]) if
   list_of_nominal_arguments(T).

transparent_particle_verb_lr lex_rule
  Dtr
 **>
( transparent_particle_verb_lr,
  dtr:Dtr)
morphs
  X becomes X.


get_prefix(plus, (a_ [g,e])) if true.
get_prefix(minus,(a_ [])   ) if true.


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Flexion von Nomina

% Die Endung legt Kasus und Numerus fest. Welche Kombinationen möglich sind,
% steht in den Tabellen in suffixes.pl. Jede Form wird nur einmal erzeugt,
% die Auswahl zwischen den Tabellenzeilen erfolgt verzögert.
noun_infl_lr *>
(synsem:(Synsem,
         loc:(cat:head:case:morph_case:Case,
              cont:ind:num:Num)),
 affix:(noun_i_suffix,
        num:Num,
        morph_case:Case),
 dtr:(%det_noun_le,   % Nominalstämme und abgeleitete Stämme (Gelache)
      stem,
      synsem:(Synsem,
              loc:cat:head:noun),
      infl:noun_infl)).

% Der Umlautstamm (Bücher, Söhne) wird nur für Pluralformen verwendet.
noun_infl_lr lex_rule
( infl:umlaut:Umlaut,
  Dtr
)
 **>
( noun_infl_lr,
  dtr:Dtr,
  affix:(Affix,
         noun_i_suffix,
         phon:[(a_ AffixPhon)]))
if get_irreg_n_stem(Affix,Umlaut,a_ IStem)
morphs
  X becomes (X,AffixPhon) when IStem = none,
  X becomes (IStem,AffixPhon).


% Beamter, Gesandter: Die Endungen sind die der attributiven Adjektive.
adj_noun_infl_lr *>
(synsem:(Synsem,
         loc:cat:spr:[arg:loc:cat:head:(case:morph_case:Case,
                                        gen:Genus,
                                        num:Num,
                                        dtype:DType)]),
 affix:(attr_adj_i_suffix,
        dtype:DType,
        num:Num,
        gen:Genus,
        morph_case:Case),
 dtr:(noun_stem,
      synsem:Synsem,
      infl:adj_infl)).


adj_noun_infl_lr lex_rule
  Dtr
 **>
( adj_noun_infl_lr,
  dtr:Dtr,
  affix:phon:[(a_ Suffix)])
morphs
  X becomes (X,Suffix).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Flexion von Artikelwörtern (ein, jed-, all-, mein- usw.)

det_infl_lr *>
  (synsem:(Synsem,
           loc:cat:head:(det,
                         num:Num,
                         gen:Gen,
                         case:morph_case:Case,
                         dtype:DType)),
   affix:(det_i_suffix,
          num:Num,
          gen:Gen,
          morph_case:Case,
          dtype:DType),
   dtr:(determiner_stem,
        synsem:Synsem,
        infl:det_infl)).


overt_det_infl_lr lex_rule
 (overt_det_stem,
  Dtr)
**>
(overt_det_infl_lr,
 dtr:Dtr,
 affix:phon:[a_ Suff])
morphs
  X becomes (X,Suff).

poss_infl_lr lex_rule
 (possessive_stem,
  Dtr)
**>
(poss_infl_lr,
 dtr:Dtr,
 affix:phon:[a_ Suff])
morphs
  X becomes (X,Suff).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Ableitungen

% -bar-Adjektive: lesbar, erzählbar, anlachbar
% Das Objekt mit strukturellem Kasus wird zum Subjekt des Adjektivs, das
% designierte Argument (Agens) wird nicht realisiert, und es wird eine
% Modalrelation eingeführt: das lesbare Buch = das Buch, das gelesen werden kann.
%
% * zwingbar (verbales erstes Argument), * helfbar (kein Objekt mit strukturellem Kasus),
% * habbar, * bekommbar (Hilfsverben)
%
% Wie beim zu-Partizip werden die Argumente angehoben: Sie gehören zum Verb
% und bekommen ihren Kasus im Valenzrahmen des Adjektivs.
% Bei Partikelverben steht die Partikel am Anfang der ARG-ST und bleibt dort.
% Die Partikel wird dann von der Partikelregel (particle-verb-lr-hack.pl) vor das
% flektierte Adjektiv gesetzt: anlachbare.
%
% erzählen: [Akk, Dat, Nom] -> erzählbar: [Akk, Dat]
% anlachen: [an, Akk, Nom]  -> anlachbar: [an,  Akk]
bar_derivation_lr *>
(% derived_stem & isect_modifier & relational_two_rels_lr
 synsem:(loc:(cat:(head:adj,
                   spr:[]),
              cont:ind:event),
         nonloc:Nonloc,
         lex:Lex,
         trace:Trace),
 inf_marking:minus,
 rels:[(pres_ind,
         arg0:Ind,
         arg3:ModalLTop),
        (können_rel, % dürfen_können_müssen_sollen_rel,
         lbl:ModalLTop,
         arg0:Ind,
         %arg1:SubjInd,
         arg3:VLTop)|Rels],
 dtr:(stem,
      synsem:(loc:(cat:(head:(verb,
                              aux:minus),
                        da:[@blocked_np_ref]),   % nur Verben mit designiertem Argument
                   cont:ltop:VLTop),
              nonloc:Nonloc,
              lex:Lex,
              trace:Trace),
      rels:Rels)).

/*
bar_derivation_lr *>
( (synsem:loc:cat:arg_st:raise(append(Others,[Obj])),
   dtr:(@not(particle_verb),
        synsem:loc:cat:arg_st:[(Obj,
                                @np_str)|append(Others,[_])]))
 ;
  (synsem:loc:cat:arg_st:raise([Particle|append(Others,[Obj])]),
   dtr:(particle_verb,
        synsem:loc:cat:arg_st:[Particle,(Obj,
                                         @np_str)|append(Others,[_])]))).
*/

bar_derivation_lr *>
 (synsem:loc:cat:arg_st:raise(append(Rest2,[Obj|Rest1])),   % Das ARP findet das Objekt auch vor einer Dativ-NP.
  dtr:synsem:loc:cat:(da:DA,
                      arg_st:append(Rest2,[(Obj,
                                            @np_str)|append(Rest1,DA)]))).


bar_derivation_lr lex_rule
  Dtr
 **>
( bar_derivation_lr,
  dtr:Dtr)
morphs
  X becomes (X,bar).


% Ge-...-e-Nominalisierung: Gelache, Gerenne, Angelache
% Die Argumente des Verbs werden nicht realisiert. Bei Partikelverben bleibt
% die Partikel auf der ARG-ST und wird wie bei den Partizipien von der
% Partikelregel davorgesetzt.
ge_e_nominalization_lr *>
(synsem:loc:cont:ind:(num:sg,
                      gen:neu),
 inf_marking:minus,
 infl:(noun_infl,
       fk:nfk_1,
       morphophon:gen_e:minus),
 rels:hd:(repeated_event_rel,
          arg3:VLTop),
 dtr:(stem,
      synsem:loc:(cat:head:(verb,
                            aux:minus),
                  cont:ltop:VLTop))).

ge_e_nominalization_lr *>
 (synsem:loc:cat:arg_st:append((ClusterParts,
                                list_of_non_move_arguments),[_Det]), % Left Branch Condition, Extraktion der Partikel ist
                                                      % in der Nominalphrase natürlich nicht möglich.
                                                      % Das sollte irgendwo prinzipiell geregelt sein.,
  dtr:synsem:loc:cat:arg_st:append((ClusterParts,
                                    list_of_complex_forming_arguments),
                                   (list_of_non_complex_forming_arguments,
                                       list_of_blocked_arguments))).
            
ge_e_nominalization_lr lex_rule
  Dtr
 **>
( ge_e_nominalization_lr,
  synsem:loc:cat:spr:[arg:loc:cat:head:gen:neu],
  dtr:Dtr)
morphs
  X becomes (ge,X,e).


% Im Prinzip ist das eine Liste von LEX+-Elementen, aber das
% würde ein zu großes Lexikon erzeugen, das Lexikoneinträge enthält,
% die wegen syntaktischer Prinzipien nie genutzt werden würden.
% Für die hier interessierenden Fälle sind nur die Partikeln interessant,
% also wird eine Einschränkung auf die Wortart vorgenommen.
fun list_of_complex_forming_arguments(-).
list_of_complex_forming_arguments(L) if
   when( (L=(e_list;ne_list)),
         undelayed_list_of_complex_forming_arguments(L) ).

undelayed_list_of_complex_forming_arguments([]) if true.
undelayed_list_of_complex_forming_arguments([arg:loc:cat:head:part|T]) if     %([arg:lex:plus|T]) if
   list_of_complex_forming_arguments(T).


% Umlautstamm für den Plural. Wie bei den Verben wird erst gewählt,
% wenn die Endung bekannt ist, und nur dann, wenn die Tabellenzeilen
% verschiedene Stämme verlangen (Vater/Väter: endungslos in beiden Numeri).
get_irreg_n_stem((Affix,
                  phon:Phon),Umlaut,IrregStem) if
  when(Phon=(e_list;ne_list)
       ,prolog(suffix_stem_choice(noun,Affix,Umlaut,IrregStem))).

noun_get_irreg_stem((num:pl),(a_ Stem),(a_ Stem)) if !,true.
noun_get_irreg_stem(_,_,(a_ none)) if true.

:- multifile morphology_stem/4.
morphology_stem(noun,Affix,Umlaut,Selected) :-
  fs_noun_get_irreg_stem(Affix,Umlaut,Selected),
  get_type(Selected,a_ Value),(var(Value) -> Value=none ; true).


%fun get_irreg_v_stem(-,+,+).

get_irreg_v_stem((Affix,
                  phon:Phon),VStems,IrregStem) if
  when(Phon=(e_list;ne_list)
       ,undelayed_get_irreg_v_stem(Affix,VStems,IrregStem)).


%verb_get_irreg_stem(_Affix,VStems,_)  if prolog((write(VStems),nl)),fail.

verb_get_irreg_stem((temo:pres_ind_conj),                (pres2:(a_ none)),     (a_ none    ))  if !,true.

% ich fange, du fängst, er fängt
% ich habe, du hast, er hat
verb_get_irreg_stem((fk:(v_strong;mixed;v_weak),
                     temo:pres_ind, per:second_or_third,num:sg),(pres2:(a_ Pres2Stem)),(a_ Pres2Stem)) if !,true.


verb_get_irreg_stem((fk:(v_strong;mixed;v_weak),
                     temo:pres_imp),                     (imp_st:(a_ Pres2Stem)),(a_ Pres2Stem)) if !,true.

% Ich darf, du darfst, er darf, wir dürfen, ihr dürft, sie dürfen
% the irregular stem in sg:
verb_get_irreg_stem((fk:modal,
                     temo:pres_ind,
                     num:sg),                            (pres2:(a_ Pres2Stem)),(a_ Pres2Stem)) if !,true.


verb_get_irreg_stem((temo:pres_conj,per:second_or_third,num:sg),_,     (a_ none    ))  if !,true.

% ich fange, ich habe
verb_get_irreg_stem((fk:(v_strong;mixed),
                     temo:pres_ind_conj,per:first,num:sg),      _,                     (a_ none    ))  if !,true.


% versuchtest
verb_get_irreg_stem((temo:past_ind_conj),                (past:(a_ none),
                                                          conj:(a_ none)),      (a_ none    ))  if !,true.

% ich fing, ..., ich durfte, ...
verb_get_irreg_stem((temo:past_ind),                     (past:(a_ PastStem)),  (a_ PastStem))  if !,true.

% If a conj stem is definied, take it, otherwise return the past stem.
% kommen, kam, käme
% fangen, fing, finge
verb_get_irreg_stem((temo:past_conj),                    (conj:(a_ ConjStem)),  (a_ ConjStem))  if !,prolog(ConjStem\=none).
verb_get_irreg_stem((temo:past_conj),                    (past:(a_ ConjStem)),  (a_ ConjStem))  if !,prolog(ConjStem=none).


verb_get_irreg_stem(_,          _,                     (a_ none    ))  if true.




% Avoid selecting a person/number/mood when all compatible rows use one stem.
undelayed_get_irreg_v_stem(Affix,VStems,Stem) if
  prolog(suffix_stem_choice(Affix,VStems,Stem)).

% Grammar-specific ordered stem rules used by the generic morphology helper.
:- multifile morphology_stem/3.
morphology_stem(Affix,Stems,Selected) :-
  fs_verb_get_irreg_stem(Affix,Stems,Selected),
  % An unspecified alternative stem permits the regular stem (none).
  % This callback is evaluated on a private copy by morphology.pl.
  get_type(Selected,a_ Value),(var(Value) -> Value=none ; true).


% Experimental raising slot for a participle's blocked subject.
% DA remains linked to the original argument and its semantic role. Only the
% realization/raising flags are shared with SUBJ before an argument is raised.
% Thus coordinated passive participles can share their HEAD.SUBJ slot without
% identifying the role-bearing DA arguments. Perfect haben raises the common
% slot, which then identifies its SYNSEM with each conjunct's DA SYNSEM.
% Empty DA stays empty, preserving unaccusative participles and perfect sein.
fun participle_raising_slot(+,-).
participle_raising_slot(DA,Subj) if
  when(DA=(e_list;ne_list),participle_raising_slot_known(DA,Subj)).
participle_raising_slot_known([],[]) if true.
participle_raising_slot_known(
  [(arg:Original,raised:Raised,realized:Realized)],
  [(arg:Slot,raised:Raised,realized:Realized)]) if
  when(Raised=(plus;minus),participle_raising_slot_link(Raised,Original,Slot)).
participle_raising_slot_link(plus,Synsem,Synsem) if true.
participle_raising_slot_link(minus,Original,Slot) if
  (inactive_participle_subject(Original),inactive_participle_subject(Slot)).

% A blocked subject and its unused proxy are saturated placeholders. They
% are nominal and cannot supply further syntactic arguments. Close their valence when the
% raising decision is known, preserving the role-bearing semantic index.
inactive_participle_subject(loc:cat:(head:noun,da:[],spr:[],comps:[])) if true.
