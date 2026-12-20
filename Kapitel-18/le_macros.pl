% -*- coding: utf-8; mode: trale-prolog -*-
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%   $RCSfile: le_macros.pl,v $
%%  $Revision: 1.4 $
%%      $Date: 2007/03/05 11:26:29 $
%%     Author: Stefan Mueller (Stefan.Mueller@cl.uni-bremen.de)
%%    Purpose: Eine kleine Spielzeuggrammatik für die Lehre
%%   Language: Trale
%      System: TRALE 2.7.5 (release ) under Sicstus 3.10.1
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

:- multifile ':='/2.
:- discontiguous ':='/2.

:- multifile '*>'/2.
:- discontiguous '*>'/2.

:- multifile if/2.
:- discontiguous if/2.

:- multifile fun/1.
:- discontiguous fun/1.


% stems and words
overt_le *>
 (%sign,
  synsem:(nonloc:slash:[],
          trace:minus)).

overt_le *>
 (%sign,
  phon:ne_list).


% normale Wörter selegieren nie DSL:local-Elemente.
% Nur über LR abgeleitete Wörter tun dies.
% Beschränkung wird gebraucht, um die Einbettung einer
% Verbspur unter ein Hilfs- oder Modalverb auszuschließen.
%
% * Der Frau den Aufsatz _v will er.
%
% Kann nicht für overt_le gelten, weil coord_word etwas in DSL haben kann.
%
%overt_le *>
verb_stem *>
  synsem:loc:cat:arg_st:list_of_non_dsl_synsems.


fun list_of_non_dsl_synsems(-).
list_of_non_dsl_synsems(L) if
   when( (L=(e_list;ne_list)),
         undelayed_list_of_non_dsl_synsems(L) ).

undelayed_list_of_non_dsl_synsems([]) if true.
undelayed_list_of_non_dsl_synsems([arg:loc:cat:head:dsl:none|T]) if
   list_of_non_dsl_synsems(T).


% Nur Verben und adjektivische Partizipien können mit zu kombiniert
% werden. Unflektierte Wörter sind immer ZU-.
% ZU ist nur ein technisches Hilfsmerkmal.
% alle sichtbaren Lexikonelemente außer Lexikonregeln
overt_le *> inf_marking:minus.

% Alle Töchter außer denen in der zu-Regel müssen inf_marking:minus sein.
% to do

non_overt_le *>
  (%empty_rel_le,
   phon:[],
   inf_marking:minus).

trace *>
  synsem:trace:extraction_or_vm.

e_trace *>
 (%trace,
  synsem:(loc:Loc,
          nonloc:slash:[Loc],
          trace:extraction)).


% Die alte zyklische Verbspur. Im Prinzip bräuchte man nicht mal die Information darüber, dass es ein Verb und final ist.
v_trace *>
 (%trace,
  %non_slashed_le,
  %spr_saturated_le
  synsem:(loc:(Loc,
               cat:head:(verb,
                         initial:minus,
                         dsl:Loc)),
          trace:vm)).


/*
v_trace *>
 (%trace,
  %non_slashed_le,
  %spr_saturated_le
  synsem:(loc:(cat:(head:(verb,
                          initial:minus,
                          subj:Subj,
                          dsl:(cat:(head:subj:Subj,
                                    da:DA,
                                    spr:Spr,
                                    comps:Comps,
                                    arg_st:ArgSt),
                               cont:Cont)),
                    da:DA,
                    spr:Spr,
                    comps:Comps,
                    arg_st:ArgSt),
                 cont:Cont),
            trace:vm)).
*/

empty_determiner *>
  synsem:trace:minus.

empty_rel_le *>
 (%sign,
  synsem:nonloc:rel:[]).

empty_slash_le *>
 (%sign,
  synsem:nonloc:slash:[]).



rel_pronoun *>
 (%overt_word,
  synsem:(loc:cont:ind:Ind,
          nonloc:rel:[ind:Ind])).

% complementizer_like_sign erbt hiervon.
% V1-Regel und Komplementierer.
spr_saturated_le *>
  synsem:loc:cat:spr:[].

saturated_word *>
 synsem:loc:cat:arg_st:[].

% Für Artikelwörter und das Possessivpronomen.
% Die RELS- und HCONS-Liste ist offen, so dass
% entweder nur die Information über einen Quantor darin
% enthalten sein kann oder aber noch weitere Relationen und HANDLE-Constraints.
determiner_le *>
 (%saturated_word Diese Information steht in der signatur
  synsem:loc:cat:head:(det,
                       spec:loc:cont:(ind:Ind,
                                      ltop:NLTop)),
  rels:hd:(% eine Relation eines Quantors z.B. exists_q
           arg0:Ind,
           rstr:Restr),
  hcons:[(qeq,
          harg:Restr,
          larg:NLTop)]).

determiner(Numerus,DType) :=
 (synsem:loc:cat:head:(num:Numerus,
                       dtype:DType)).

determiner(Case,Numerus,Genus,DType) :=
(%determiner_word,
 @determiner(Numerus,DType),
 synsem:loc:cat:head:(case:morph_case:Case,
                      gen:Genus)).

% Definitheit (CONT:DEFINITENESS des Nomens) für LP-Regeln, nach dem Quantor
% des Determinators. Der Determinator legt sie über SPEC im CONT-Wert des
% Nomens fest, Kopfphrasen mit nominalem Kopf übernehmen den Wert der
% Kopftochter (syntax.pl). Possessiva haben def_q.
(determiner_le, rels:hd:def_q)    *> synsem:loc:cat:head:spec:loc:cont:definiteness:definite.
(determiner_le, rels:hd:exists_q) *> synsem:loc:cat:head:spec:loc:cont:definiteness:indefinite.
(determiner_le, rels:hd:udef_q)   *> synsem:loc:cat:head:spec:loc:cont:definiteness:indefinite.
(determiner_le, rels:hd:every_q)  *> synsem:loc:cat:head:spec:loc:cont:definiteness:universal.

% Genau ein Element in der RELS- und HCONS-Liste.
% Ließe sich mit rels:tl:e_liste effizienter aufschreiben. Aber weniger lesbar.
determiner *> 
 (%determiner_word
  rels:[_]).

% leerer Determinator und overte Determinatoren
det(Numerus,DType,Quant) :=
 (@determiner(Numerus,DType),
  rels:hd:Quant).

% Determinatoren mit Genus
det(Case,Numerus,Genus,DType,Quant) :=
(@determiner(Case,Numerus,Genus,DType),
 overt_determiner_word,   % Vollform (der, die, das)
 @det(Numerus,DType,Quant)).

% Determinatoren ohne Genus
det(Case,Numerus,DType,Quant) :=
  @det(Case,Numerus,genus,DType,Quant).

% Flektierbare Artikelwörter: Kasus, Genus und Numerus des Nomens kommen
% über die Flexionsregel (suffixes.pl). FK: dfk_mixed (ein, mein) oder
% dfk_strong (jed-, all-).
det_stem(Numerus,FK,Quant) :=
 (overt_det_stem,
  synsem:loc:cat:head:num:Numerus,
  infl:(det_infl,
        fk:FK),
  rels:hd:Quant).

% Sowohl für normale Possessiva als auch für possessive Relativpronomina.
possessive *>
 (%determiner_word
  synsem:loc:(cat:head:spec:loc:cont:ind:Ind2,
              cont:(ind:Ind,
                    ltop:LTop)),
  rels:[def_q,
        (poss_rel,
            lbl:LTop,
            arg0:event,
            arg1:Ind,
            arg2:Ind2)]).

% sein Affe: Der LTOP ist mit dem LTOP des Nomens identisch.  Bei possessiven Relativpronomina wie
% in Der Affe, dessen Kind schläft, lacht.  wird der LTOP-Wert nicht mit dem des Nomens
% identifiziert, sondern mit dem des Relativsatzes und dann mit dem des modifizierten Nomens. Siehe unten.
% Idee aus ERG 2025-04-04
simple_possessive *>
 (%possessive,
  synsem:loc:(cat:head:spec:loc:cont:ltop:NLTop,
              cont:ltop:NLTop)).
 

% Possessivstämme: mein, dein, sein, ihr
possessive_stem(Person,Numerus,Genus) :=
 (possessive_stem,
  synsem:loc:(cat:head:det,
              cont:ind:(per:Person,
                        num:Numerus,
                        gen:Genus)),
  infl:(det_infl,
        fk:dfk_mixed)).

possessive(Case,Person,Numerus,Genus,NNumerus,NGenus,DType) :=
 (@determiner(Case,NNumerus,NGenus,DType),
  simple_possessive,
  synsem:loc:cont:ind:(per:Person,
                       num:Numerus,
                       gen:Genus)).


% Die folgenden XP-Makros werden als Abkürzung in Valenzrahmen
% verwendet.


np :=
  (arg:loc:cat:(spr:list_of_spirits,
                comps:list_of_spirits),
   arg:loc:cat:head:noun).

% eine NP mit strukturellem Kasus
% Diese Makros werden auch vom Kasus-Prinzip verwendet und da kann realized:plus sein.
% Deshalb dürfen sie nicht von @argument erben.
np_str :=
  (@np,
   @np_str_speed, % Für den Generator: Kasus wird auf nom-gen-acc festgelegt. Damit ist Dativ beim Generieren ausgeschlosen. Folgt eigentlich aus Kasusprinzip, aber das wird erst verzögert angewendet. Siehe generator-speed.pl
   arg:loc:cat:head:case:case_type:str).

np_lex :=
  (@np,
   arg:loc:cat:head:case:case_type:lex).


% Alle Argumente, die in Valenzrahmen spezifiziert werden, sind realized:minus.
% Es gibt auch solche, die nicht spezifiziert sondern angehoben werden.
% Diese können realized:plus oder realized:minus sein, das hängt davon ab,
% ob sie in einer Projektion im Vorfeld realisiert wurden, oder nicht.
% Die Makros np_str, np_str(Per,Num) und np_lex werden für Kasusvergabe
% und für Kongruenz genutzt. Bei ihnen darf also der REALIZED-Wert nicht
% spezifiziert sein.
argument :=
  realized:minus.

argument_np :=
  (@argument,
   @np).

xp :=
  (@argument,
   arg:loc:cat:(spr:list_of_spirits,
                comps:list_of_spirits)).

% kennen, helfen, denken an
xp(Ind) :=
  (@xp,
   arg:loc:cont:ind:Ind).

np_ref :=
  (@argument_np,
   arg:loc:cont:ind:ref).

argument_np_lex :=
  (@argument_np,
   @np_lex).

np(Ind) :=
  (@np_ref,
   arg:loc:cont:ind:Ind).

np_expl :=
  (@argument_np,
   @np_str,
   arg:loc:cont:ind:expl).

% das Subjekt von Adjektiven, Infinitiven und vom Passiv
pro_np :=
 (@np,
  arg:(loc:cat:(spr:[],       % ansonsten hängt ein Constraint rum
                comps:[]),
       lex:minus),
%  realized:plus,
  raised:minus).         

fun list_of_pro_nps(-).
list_of_pro_nps(L) if
   when( (L=(e_list;ne_list)),
         undelayed_list_of_pro_nps(L) ).

undelayed_list_of_pro_nps([]) if true.
undelayed_list_of_pro_nps([@pro_np|T]) if
   list_of_pro_nps(T).


% attributive Adjektive
pro_np(Ind) :=
 (@pro_np,
  @np(Ind)).

pro_np_ref :=
 (@np_ref,
  @pro_np).

pro_np_str :=
 (@np_str,
  @pro_np).


% für Passiv und Partizipien
blocked_np_ref :=
 (@pro_np_ref,
  realized:minus).

blocked_np_ref(Ind) :=
 (@blocked_np_ref,
  @np(Ind)).

np_str(Ind) :=
  (@np_str,
   @np(Ind)).

np_str(Per,Num) :=
  (@np_str,
   arg:loc:cont:ind:(per:Per,
                     num:Num)).

%pro_np_ref_str(Ind) :=
%  (@pro_np_ref,
%   @np_str(Ind)).


lex(Case) :=
 (case_type:lex,
  morph_case:Case).


np(Case,Ind) :=
  (@np(Ind),
   arg:loc:cat:head:case: @lex(Case)).


np_(Per,Num) :=
 (@np,
  arg:loc:cont:ind:(per:Per,
                    num:Num)).

no_noun :=
  (arg:loc:cat:head: @not(noun)).

nbar :=
  (loc:cat:(head:noun,
            spr:[realized:minus],
            comps:list_of_spirits)).

nbar(Ind) :=
  (@nbar,
   loc:cont:ind:Ind).

pp :=
  (@xp,
   arg:loc:cat:head:(prep,
                     case:case_type:lex)).

pp(Ind) :=
  (@pp,
   @xp(Ind)).

pp(PForm,Case) :=
  (@pp,
   arg:loc:cat:head:(pform:PForm,
                     case:morph_case:Case)).

pp(PForm,Case,Ind) :=
  (@pp(PForm,Case),
   arg:loc:cont:ind:Ind).

% This does not inherit from xp and hence is not marked as realized:minus.
% Therefor it is compatible with both realized:plus and realized:minus and hence optional.
% The part of speech follows from pform.
optional_passive_pp(Ind) :=
  arg:loc:(cat:head:(pform:von_pform,
                     case:(case_type:lex,
                           morph_case:dat)),
            cont:ind:Ind).


% Partikel über Lexikonregel selegiert
particle :=
  (@argument,
    arg:(
    loc:cat:head:part)).

% Partikel von Lexikoneinträgen nicht transparenter Verben selegiert
particle(Part) :=
  (@particle,
    arg:(
    loc:cat:head:form:Part,
    lex:plus)).


% Could be done in signature.tdl, but then the HCONS feature would not be displayed
non_scopal_le *>
  hcons:[].

% expletives and markers and passive auxiliaries
non_relational_le *>
  rels:[].

% passive auxiliaries share the CONT value with the embedded V,
% so they have a relational KEY.
non_scopal_non_relational_no_key_le *>
  synsem:loc:cont:key:none.

% complement prepositions and some complementizers: no relation of their own,
% so KEY none (needed by the LP rules on "nicht"); IND and LTOP come from the argument.
transparent_head_le *>
 synsem:loc:(cat:arg_st:[arg:loc:cont:(ind:Ind,
                                       ltop:LTop)],
             cont:(ind:Ind,
                   ltop:LTop,
                   key:none)).


arg0_le *>
  (synsem:loc:cont:ind:Ind,
   rels:hd:arg0:Ind).

ltop_lbl_le *>
  (synsem:loc:cont:ltop:Lbl,
   rels:hd:lbl:Lbl).

ltop_lbl_le *>
  (synsem:loc:cont:key:Key,
   rels:hd:Key).


% alle Nomina
noun_le *>
 (%word
  synsem:loc:cat:head:(noun,
                       initial:plus)).

% Nomen mit Determinator
det_noun_le *>
(%noun_word,
  %non_scopal_le
  %relational_arg0_word,  % enthält auch lbl:LTop
  synsem:(loc:(cat:(head:case:Case,
                   spr:[_],
                                % Das letzte Element der ARG-ST-Liste ist der Determinator.
                   arg_st:last((@argument,
                                arg:(loc:cat:(head:(det,
                                                  case:Case,
                                                  num:Numerus,
                                                  gen:Genus),
                                            spr:[],
                                            comps:[]))))),
              cont:(npro,       % Definitheit vom Determinator über SPEC
                    ind:(       % Der Typ index folgt aus der Anwesneheit der Merkmale per, num, gen
                                per:third,
                                num:Numerus,
                                gen:Genus)) ))).
 

% alle einfachen Nomina (ohne Argument)
simple_noun *>
 (%det_noun_word,
  synsem:loc:cat:arg_st:tl:e_list ).


% Nominalstämme. Kasus und Numerus kommen über die Flexionsregel.
% Bei Mädchen, Weib usw. sind SynGenus und SemGenus
% verschieden.
noun(SynGenus,SemGenus,Relation,Sort) :=
 (simple_noun_stem,
  synsem:loc:(cat:spr:[arg:loc:cat:head:gen:SynGenus],
              cont:ind:(gen:SemGenus,
                        sort:Sort)),
  infl:noun_infl,
  rels:[Relation]).

% Normalerweise sind die Genus-Werte aber gleich.
% Haus
noun(Genus,Relation,Sort) :=
 (@noun(Genus,Genus,Relation,Sort)).

noun(Genus,Relation) :=
 (@noun(Genus,Genus,Relation,anything)).

% Beamter, Verwandter: adjektivisch flektiert, nie Neutrum.
adj_noun(Relation,Sort) :=
 (simple_noun_stem,
  synsem:loc:(cat:spr:[arg:loc:cat:head:gen:fem_or_mas],
              cont:ind:(gen:fem_or_mas,
                        sort:Sort)),
  infl:adj_infl,
  rels:[Relation]).


% keine Extraktion des Genitivs, aber Extraktion der PP
% Kasuszuweisung nur unter Adjazenz.
%   ein Bild des Affen
% * dessen ich ein Bild gemalt habe
%   ein Bild von dem Affen
% * von dem ich eine Bild gemalt habe
relational_noun *>
 (%det_noun_word
  synsem:loc:cat:arg_st:[((@np_str(Ind2),
                           arg:(loc:cat:head:case:morph_case:gen,
                                nonloc:slash:[]))
                         ;@pp(von_pform,dat,Ind2)),_],
   rels:hd:arg1:Ind2).

% * Der Affe, ein Bild von dessen Kind er kennt lacht.
% * Der Affe, ein Bild dessen Kindes er kennt lacht.
relational_noun *>
 (%det_noun_word
  synsem:loc:cat:arg_st:hd:arg:nonloc:rel:[]).


relational_noun(Genus,Relation,Sort) :=
 (relational_noun_stem,
  synsem:loc:(cat:spr:[arg:loc:cat:head:gen:Genus],
              cont:ind:gen:Genus),
  infl:noun_infl,
  rels:[(Relation,
         arg0:sort:Sort)]).

pronoun(Case,Person,Numerus,Genus) :=
  (synsem:loc:(cat:head:case:morph_case:Case,
               cont:ind:(per:Person,
                         num:Numerus,
                         gen:Genus))).

% pers_pronoun *>
%  (%noun_word,
%   %saturated_word
%   loc:cont:ind:Ind,
%   rels:[(pronoun_q,
%          arg0:Ind,
%          rstr:Restr),(pronoun_rel,
%                       lbl:PronounRel,
%                       arg0:Ind)],
%   hcons:[(qeq,
%           harg:Restr,
%           larg:PronounRel)]).

/*
pers_pronoun *>
 (%noun_word,
  %saturated_word
  loc:cont:ind:ref).
*/

pers_pronoun *> synsem:loc:cont:(ppro,definiteness:definite).
expl_pronoun *> synsem:loc:cont:(pron,definiteness:nonreferential).
nominal_rel_pronoun *> synsem:loc:cont:(pron,definiteness:definite).
proper_noun *> synsem:loc:cont:(npro,definiteness:definite).

pers_pronoun(Case,Person,Numerus,Genus) :=
 (pers_pronoun,
  @pronoun(Case,Person,Numerus,Genus)).

% ich, du haben kein spezifiziertes Genus
pers_pronoun(Case,Person,Numerus) :=
  (@pers_pronoun(Case,Person,Numerus,genus)).

(pers_pronoun,
 synsem:loc:cont:ind:(per:first,
                      num:sg))  *> synsem:loc:cont:ind:sort:human.

% wir oder ihr können Katzen einschließen.
(pers_pronoun,
 synsem:loc:cont:ind:(per:first,
                      num:pl))  *> synsem:loc:cont:ind:sort:agentive.

(pers_pronoun,
 synsem:loc:cont:ind:per:second) *> synsem:loc:cont:ind:sort:agentive.


expl_pronoun *>
 (%overt_saturated_non_rel_pronoun
  synsem:loc:(cat:head:case:morph_case:nom_or_acc,
              cont:ind:expl)).


% der, die, das
rel_pronoun(Case,Person,Numerus,Genus) :=
 (nominal_rel_pronoun,
  @pronoun(Case,Person,Numerus,Genus)).

% LTOP wird hochgereicht und dann mit dem des modifizierten Nomens identfiziert.
% ERG 2025-04-04
possessive_rel_pronoun *>
 (%possessive
  synsem:(loc:cont:ltop:LTop,
          nonloc:rel:[ltop:LTop])).

% dessen Kind, dessen Blume, dessen Roman referiert auf Maskulinum/Neutrum
% deren Kind, deren Blume, deren Roman refereirt auf Femininum oder Plural
possessive_rel_pronoun(Genus,Numerus) :=
 (possessive_rel_pronoun,
  synsem:loc:cont:ind:(per:third,
                       num:Numerus,
                       gen:Genus)).


proper_noun *>
 (%noun_word,
  %saturated_word
  synsem:loc:cont:(ind:(Ind,
                        per:third,
                        num:sg),
                   key:Key),
  rels:[(proper_q,
         arg0:Ind,
         rstr:Restr),(Key,
                      named_rel,
                      lbl:NamedRel,
                      arg0:Ind)],
  hcons:[(qeq,
          harg:Restr,
          larg:NamedRel)]).


proper_noun(Genus,Name,Sort) :=
 (proper_noun,
  synsem:loc:cont:ind:(gen:Genus,
                       sort:Sort),
  rels:tl:hd:name:Name).



particle *>
 synsem:(loc:cat:(head:part,
                  spr:[]),
         lex:plus % schließt direkte Verwendung als Adjunkt aus
        ).

% anders als bei echten Adjunkten werden die Quantoren des modifizierten
% Elements nicht zu Quantoren der Partikel angehoben.
modifying_particle *>
 (synsem:loc:cat:head:(mod:loc:cat:head:verb,
                       prd:minus)).


% Es muss noch weitere Klassen geben, in diesem Sprachausschnitt
% sind aber nur die folgenden zwei relevant.
% Sie fährt den Flughafen an.
% gerichtet_auf(fahren(x),Ind)
subj_isect_modifying_particle *>
 (% modifying_particle,
  % isect_v_modifier_word,
  synsem:loc:(cat:(head:(subj:[Subj],
                         mod:loc:(cat:arg_st:append(list_of_complex_forming_arguments,[@np_str]),
                                  cont:(ltop:LTop,
                                        ind:Event))),
                   arg_st:[(Subj,
                            @np_str(Ind))]),
              cont:(ltop:LTop,        % Das Teilen von LTOP geschieht normalerweise im Head-Adjunct-Schema, aber da kommt die Partikel nicht vorbei.
                    ind:Event)),
  rels:hd:arg2:Ind).

% loslachen = beginnen_rel(arg1:h1), h1:lachen(x)
subj_less_scopal_modifying_particle *>
 (%modifying_particle & scopal_v_modifier_word & saturated_word
  synsem:loc:(cat:head:(subj:[],
                        mod:loc:cat:arg_st:append(list_of_complex_forming_arguments,[@np_str])),
              cont:ind:Event),
  rels:hd:arg0:Event).

% vorvorschlafen = vor_rel(arg1:h1), h1:vor_rel(arg1:h2), h2:schlafen(x)
% Anders als los und herum verbindet sich vor auch mit mehrstelligen Verben.
unrestricted_scopal_modifying_particle *>
 (%modifying_particle & scopal_v_modifier_word & saturated_word
  synsem:loc:(cat:head:(subj:[],
                        mod:loc:cont:aktionsart:Aktionsart),
              cont:(ind:Event,
                    aktionsart:Aktionsart)),
  rels:hd:arg0:Event).

non_trans_particle *>
  synsem:loc:(cat:head:(mod:none,
                        subj:[],
                        prd:minus),
              cont:ind:expl).

% Der Lexikoneintrag für nicht-transparente Partikelverben. Diese tragen nichts
% zur Bedeutung bei. Ihre Form wird vom regierenden Verb selegiert.
non_trans_particle(Part) :=
  (non_trans_particle,
   synsem:loc:cat:head:form:Part).


/*
% für die nicht-zyklische Verbspur
verb_stem *>
 (%word,
  %arg0_ltop_lbl_le
  synsem:loc:cat:head:dsl:none).
*/

verb_stem *>
 (%word,
  %arg0_ltop_lbl_le
  synsem:loc:(cat:(head:(verb,
                         initial:minus),
                   spr:[]),
              cont:ind:event)).



% alle Verben außer Modalverben und `haben'
non_flip_verb_stem *>
  synsem:loc:cat:head:flip:minus.

intrans_unacc_verb *>
  synsem:loc:cat:da:[].


% Das designierte Argument Nicht-Unakkusativischer Verben ist das letzte
% Element in der ARG-ST-Liste. Das kann eintweder eine NP mit strukturellem
% Kasus oder ein Satzargument sein.
nerg_verb *>
  (synsem:loc:cat:(head:auxf:haben,
                   da:[last_of(ArgSt)],
                   arg_st:ArgSt)).

intrans_nerg_verb *>
 (%non_flip_verb_le,
  synsem:loc:cat:arg_st:ArgSt,
  rels:[arg1:Ind])
       goal last(ArgSt,@np_str(Ind)).

% schlafen
strict_intrans_verb *>
 (%non_scopal_intrans_verb
  synsem:loc:cat:arg_st:[_]).


intrans_verb(Relation,Aktionsart) :=
 (strict_intrans_nerg_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:Relation).

intrans_verb(Relation,Aktionsart,Sort) :=
 (strict_intrans_nerg_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:(Relation,
           arg1:sort:Sort)).


intrans_unacc_verb *>
 (%non_flip_verb_le,
  synsem:loc:cat:(head:auxf:sein,
                  arg_st:ArgSt),
  rels:[arg1:Ind])
 goal last(ArgSt,@np_str(Ind)).

intrans_unacc_verb(Relation,Aktionsart) :=
 (strict_intrans_unacc_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:Relation).

intrans_unacc_verb(Relation,Aktionsart,Sort) :=
 (strict_intrans_unacc_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:(Relation,
           arg1:sort:Sort)).


np_pp_verb *> 
 (%non_scopal_intrans_verb,
  %bi_or_more_val_verb, 
  synsem:loc:cat:arg_st:[ @pp(ref), _ ]).

np_pp_verb(PForm,Case,Relation,Aktionsart) :=
 (np_pp_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  synsem:loc:cat:arg_st:hd: @pp(PForm,Case),
  rels:hd:Relation).

np_pp_verb(PForm,Case,Relation,Aktionsart,Sort1,Sort2) :=
 (np_pp_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  synsem:loc:cat:arg_st:hd: @pp(PForm,Case),
  rels:hd:(Relation,
           arg1:sort:Sort1,
           arg2:sort:Sort2)).

% regnen
expl_np_verb *>
 (synsem:loc:cat:arg_st:[ @np_expl ]).

expl_np_verb(Relation) :=
 (expl_np_verb,
  rels:[Relation]).


% grauen
subjlos_verb *>
 (%non_scopal_verb_word,
  synsem:loc:cat:(head:auxf:haben,
                  da:[],
                  arg_st:[ @np(Ind) ]),
  rels:[arg1:Ind]).

subjlos_verb(Case,Relation,Aktionsart,Sort) :=
 (subjlos_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  synsem:loc:cat:arg_st:[ @np(Case,_Ind) ],
  rels:hd:(Relation,
           arg1:sort:Sort)).

% kennen, helfen verbs with at least two arguments and a nominative
bi_or_more_val_verb *>
 (%non_scopal_verb_word,
  synsem:loc:cat:arg_st:append(_,[ @xp(Ind2), @np_str(Ind1) ]),
  rels:[(arg1:Ind1,
         arg2:Ind2)]).

% kennen
strict_trans_verb *>
 (%trans_verb = bi_or_more_val_verb
  synsem:loc:cat:arg_st:[ @np_str(_Ind), _ ]).

trans_verb(Relation,Aktionsart) :=
 (strict_trans_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:Relation).

trans_verb(Relation,Aktionsart,Sort1,Sort2) :=
 (strict_trans_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:(Relation,
           arg1:sort:Sort1,
           arg2:sort:Sort2)).


% helfen
np_np_dat_nerg_verb *>
 (%bi_or_more_val_verb
  synsem:loc:cat:arg_st:[ @np(dat,_), _ ]).

np_np_dat_verb(Relation,Aktionsart) :=
 (np_np_dat_nerg_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:Relation).

np_np_dat_verb(Relation,Aktionsart,Sort1,Sort2) :=
 (np_np_dat_nerg_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:(Relation,
           arg1:sort:Sort1,
           arg2:sort:Sort2)).

% gelingen
np_np_unacc_verb *> 
 (synsem:loc:cat:arg_st:[ @np(Ind2), @np_str(Ind1) ],
  rels:[(arg1:Ind1,
         arg2:Ind2)]).

np_np_unacc_verb(Case,Relation,Aktionsart) :=
 (np_np_unacc_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  synsem:loc:cat:arg_st:hd: @np(Case,_Ind2),
  rels:hd:Relation).

np_np_unacc_verb(Case,Relation,Aktionsart,Sort1,Sort2) :=
 (np_np_unacc_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  synsem:loc:cat:arg_st:hd: @np(Case,_Ind2),
  rels:hd:(Relation,
           arg1:sort:Sort1,
           arg2:sort:Sort2)).

ditrans_verb *>
 (%trans_verb = bi_or_more_val_verb
  synsem:loc:cat:arg_st:[ @np_str(Ind3), @np(dat,_), _  ],
  rels:[arg3:Ind3]).

ditrans_verb(Relation,Aktionsart) :=
 (ditrans_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:Relation).

ditrans_verb(Relation,Aktionsart,Sort1,Sort2,Sort3) :=
 (ditrans_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:(Relation,
           arg1:sort:Sort1,
           arg2:sort:Sort2,
           arg3:sort:Sort3)).


trans_particle_verb *>
 (%trans_verb
  synsem:loc:cat:arg_st:[ @particle, @np_str(Ind2), @np_str(Ind1) ],
  rels:[(arg1:Ind1,
         arg2:Ind2)]).

% vorschlagen
trans_verb(Relation,Aktionsart,Particle) :=
 (trans_particle_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  synsem:loc:cat:arg_st:hd: @particle(Particle),
  rels:hd:Relation).



% stimmen, fetzen Hier wäre eine Unterspezifikation NP/CP schön, leider ist die Anbindung der Semantik aber anders.
np_or_cp_verb *>
 (% nerg_verb & non_scopal_le & incoherent_le
  synsem:loc:cat:arg_st:[(@argument,
                          arg:loc:cat:(head:noun_or_comp,
                                       spr:list_of_spirits,
                                       comps:list_of_spirits))]).

(np_or_cp_verb,
 synsem:loc:cat:arg_st:hd:arg:loc:cat:head:comp) *>
 (synsem:loc:cat:arg_st:hd:arg:loc:(cat:head:cform:dass,
                                    cont:ltop:LTop),
  rels:[arg1:LTop]).

(np_or_cp_verb,
 synsem:loc:cat:arg_st:hd:arg:loc:cat:head:noun) *>
 (synsem:loc:cat:arg_st:hd: @np_str(Ind),
  rels:[arg1:Ind]).


% Die Sorte kann man per Macro nur zuweisen, wenn man eine Disjunktion hat.
np_or_cp_verb(Relation,Aktionsart,_Sort) :=
 (np_or_cp_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:Relation).

% Dass Aicke lacht, freut mich.
% Das Subjekt ist eine CP und steht wie alle Subjekte am Ende der ARG-ST.
cp_np_verb *>
 (% nerg_verb & non_scopal_le & incoherent_le
  synsem:loc:cat:arg_st:[ @np_str(Ind),
                          (@argument,
                           arg:loc:(cat:(head:(comp,
                                               cform:dass),
                                         spr:list_of_spirits,
                                         comps:list_of_spirits),
                                    cont:ltop:LTop)) ],
  rels:[(arg1:LTop,
         arg2:Ind)]).

cp_np_verb(Relation,Aktionsart) :=
 (cp_np_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:Relation).

glauben_denken_verb *>
 (%intrans_nerg_verb,
  synsem:loc:cat:arg_st:[ (@argument,
                           arg:loc:(cat:(head:(comp,
                                               cform:dass),
                                         spr:[],
                                         comps:list_of_spirits),
                                    cont:ltop:Larg)), _ ],
  rels:[arg2:Harg],
  hcons:[(qeq,
          harg:Harg,
          larg:Larg)]).


glauben_denken_verb(Relation,Aktionsart) :=
 (glauben_denken_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:Relation).

glauben_denken_verb(Relation,Aktionsart,Sort) :=
 (glauben_denken_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:hd:(Relation,
           arg1:sort:Sort)).


% Das sind die Beschränkungen, die nötig sind, damit
% keine eingebetteten Köpfe von komplexbildenden Prädikate angezogen werden.
%
% * weil er das Buch lesen [können wird]
%
% Komplexbildende Prädikate müssen immer direkt mit ihrem
% eingebetteten Kopf verbunden werden:
%
% weil er das Buch [[lesen können] wird]

non_complex_forming_synsem :=
  (loc:cat:comps:list_of_spirits,
   lex:minus).

fun list_of_non_complex_forming_arguments(-).
list_of_non_complex_forming_arguments(L) if
   when( (L=(e_list;ne_list)),
         undelayed_list_of_non_complex_forming_arguments(L) ).

undelayed_list_of_non_complex_forming_arguments([]) if true.

% Mit Spirits muß man die folgenden beiden Fälle unterscheiden:
% Das Element ist noch nicht realisiert, muß also non_complex_formin sein.
% Delay the choice until the construction supplies REALIZED. An unknown
% flag is not evidence that either alternative should be instantiated now.
% In an optional-coherence frame (for example zwingen), materializing a
% still open attracted prefix otherwise produces one choice per new cell.
% Keep traversing the known spine while the individual conditions wait.
% Its independent timing effect is not isolated from the other changes.
undelayed_list_of_non_complex_forming_arguments([H|T]) if
  (when(H=realized:(plus;minus),non_complex_argument_known(H)),
   list_of_non_complex_forming_arguments(T)).

non_complex_argument_known((@argument,
                            arg: @non_complex_forming_synsem)) if true.
non_complex_argument_known(realized:plus) if true.


% optional kohärente Verben ziehen alle Elemente auf ARG-ST an.
% auch die Verbbewegungsregeln fallen darunter.
optionally_cluster_forming_le *>
  synsem:loc:cat:arg_st:[@argument|list_of_non_complex_forming_arguments].

% Anhebungsverben aber auch die Verbbewegungsregel
% optional kohärente Verben zeihen alle Elemente von COMPS an.
% Es können weitere Argumente hinzukommen. Das Subjekt bei Hilfsverben und dann zusätzlich noch das Subjekt bei ACI-Verben.
% Die Satztypenbestimmung geht von genau einem Argument aus. Die müsste man dann ändern.
%optionally_coherent_le *>
%  synsem:loc:cat:arg_st:[arg:loc:cat:comps:Comps)|append_known_prefix(Comps,_)].

% alle Anhebungsverben, also auch die, die optional kohärent konstruieren,
% Phasenverben (beginnen), sehen, lassn und die, die obligatorisch kohärent konstruieren,
% Modalverben, Futur-Hilfsverb, Perfekt-Hilfsverb

% HCONS oder direkte Einbettung?
% Alle Anhebungsverben außer Passiv-Hilfsverben, Zustandspassiv auch.
relational_raising_verb *>
 (%raising_verb & relational_verb_stem
  synsem:loc:cat:arg_st:hd:arg:loc:cat:head:dsl:none, % the embedded verb is a real verb not a verb trace. 
  rels:[_],
  hcons:[]).

% Anhebungsverben ohne eigenes referentielles Argument: Die eingebettete Proposition ist das erste
% Argument: scheinen, beginnen, Modalverben, Futur, Perfekt
scopal_arg1_raising_verb *>
 (synsem:loc:cat:arg_st:hd:arg:loc:cont:ltop:VCont,
  rels:[arg1:VCont]).

% AcI-Verben: Das Subjekt ist das erste, die eingebettete Proposition das zweite Argument: sehen, lassen
scopal_arg2_raising_verb *>
 (synsem:loc:cat:arg_st:hd:arg:loc:cont:ltop:VCont,
  rels:[arg2:VCont]).



% DA-Wert schließt Passivierung von Hilfsverben aus.
% Zu streng für Phasenverben:
% dass der Roman / den Roman zu lesen begonnen wurde
raising_verb *>
 synsem:loc:cat:da:[].


% scheinen, not AcI, phase_verb
subj_raising_verb *>
 (%raising_verb,
  synsem:loc:cat:arg_st:[arg:loc:cat:(head:subj:(Subj,
                                                 list_of_raised_arguments), % löschen?
                                      da:DA,
                                      comps:Comps)
                        |raise(append_known_prefix(without_own_passive_pp(DA,Comps),Subj))]).


coherent_le *>
  (%optionally_coherent_le
  synsem:loc:cat:arg_st:hd:arg:lex:plus).

/*
Wodurch waren kohärente Konstruktionen sonst ausgeschlossen?
control_verb *>
  synsem:loc:cat:arg_st:hd:arg:
    (loc:cat:comps:Comps,
     lex:Lex)
  goal control_no_empty_attraction(
         attract_unrealized(Comps),Lex).

fun control_no_empty_attraction(+,-).

control_no_empty_attraction(Attracted,Lex) if
  when(Attracted=e_list,Lex=minus).
*/

% normale Wörter selegieren nie DSL:local-Elemente.
% Nur über LR abgeleitete Wörter tun dies.
% Beschränkung wird gebraucht, um die Einbettung einer
% Verbspur unter ein Hilfs- oder Modalverb auszuschließen.
%
% * Der Frau den Aufsatz _v will er.

% Das war in den vorigen Auflagen des Buches enthalten:
% overt_word *>
%   synsem:loc:cat:comps:list_of_non_dsl_synsems.
% Aber eigentlich reicht es, das für die Anhebungsverben festzuhalten. 


/*
not used

subj_raising_verb(Relation) :=
 (subj_raising_verb,
  rels:hd:Relation).

subj_raising_verb(GovVForm,Relation) :=
 (@subj_raising_verb(Relation),
  synsem:loc:cat:arg_st:hd:arg:loc:cat:head:vform:GovVForm).
*/

modal_verb *>
 (%argument_raising_verb
  synsem:loc:cat:(head:(vform:not_ppp,
                        auxf:haben),
                  arg_st:(%ArgSt,
                          hd:arg:loc:cat:head:(vform:bse,
                                               flip:minus)))). % [ dürfen _Extraction ]     % nur für Geschwindigkeit
%  rels:hd:arg1:Ind)  goal last(ArgSt,@np_str(Ind)).

% Das funktioniert sowohl für modales sein, als auch für modales haben.
% Das Buch ist zu lesen.
% Aicke hat das Buch zu lesen.
% Aicke will das Buch lesen.
%
% Schließt aber aus:
% Von ihm hat gelacht zu werden.
% Dem Mann hat geholfen zu werden.
%
% Wir brauchen es unbedingt für wollen:
%
% Aicke wird haben schlafen wollen. -> Von Aicke geschlafen wird haben werden wollen. / Geschlafen werden wollen wird von Aicke haben.
% Das geht, wenn "wollen" als Anhebungsverb analysiert wird wie in "Das will erst mal bewiesen werden."
           % * Von Aicke geschlafen wird haben werden wollen. / Geschlafen werden wollen wird von Aicke haben.
           % Das ginge mit "wollen" als reinem Anhebungsverb: "Das will erst mal bewiesen werden."
           % * Bewiesen werden wird das wollen.
           % * Das wird haben bewiesen werden wollen.
           % Das ist aber wohl idiomatisch.
%
(modal_verb_or_modal_zu_inf,
 rels:hd:wollen_rel) *>
 synsem:loc:cat:arg_st:hd:arg:loc:cat:head:subj:ne_list.
/*
 (synsem:loc:cat:arg_st:hd:arg:loc:cat:head:subj:hd:arg:loc:cont:ind:Ind,
  rels:hd:arg1:Ind). % goal last(ArgSt,@np_str(Ind)).
*/ 
 
modal_verb(Relation) :=
 (modal_verb,
  rels:hd:Relation).


% dass er das Lied hat singen müssen
modal_flip_verb(Relation) :=
 (irreg_bse_or_inf_verb_infl_lr,                % Das stimmt nicht ganz. Aber die VFORM ist bei diesem Typ unterspezifiziert.
  synsem:loc:cat:head:(vform:ppp,
                       flip:plus),
  rels:hd:Relation,
  inf_marking:minus,
  dtr:(modal_verb,
       synsem:loc:cat:head:vform:bse)).

% zum Ausschluss von Hilfsverben in der Lexikonregel für Partizipbildung
% * der das Buch zu lesen gehabte Mann
% * der das Buch gelesen gehabte Mann
aux_verb *>
  synsem:loc:cat:head:aux:plus.

non_aux_verb *>
  synsem:loc:cat:head:aux:minus.

futur_aux_verb *>
  rels:hd:futur_rel.

% gibt es nur finit und nicht past außer Konjunktiv
futur_aux_verb(Per,Num,Temo) :=
 (@irregular_verb(Per,Num,Temo),
  rels:hd:(pres_ind_conj;past_conj),
  dtr:futur_aux_verb).


% Ersatzinfinitiv ist ppp mit Tochter mit VFORM bse
irregular_verb(VForm) :=
 (
  (bse_verb_infl_lr
  ;inf_verb_infl_lr
  ;ppp_verb_infl_lr
  ),
  synsem:loc:cat:head:vform:VForm).


irregular_verb(Per,Num,TeMo) :=
 (irreg_fin_verb_infl_lr,
  % Expose the same person/number specifications used by delayed agreement.
  % This is an inspection carrier, not another agreement computation.
  agreement_generator_:(per:Per,num:Num),
  synsem:loc:cat:arg_st:subj_verb_agreement(Per,Num),
  rels:hd:TeMo).



% Passiv
passive_aux_verb *>
 (%coherent_non_flip_raising_verb
  synsem:loc:cat:arg_st:hd:arg:loc:cat:da:[@blocked_np_ref]).

% Das unpersönliche Passiv ist möglich, wenn das Subjekt Kontrolle ausübt:
%
%   weil noch gearbeitet wurde
% * weil heute gefetzt wurde
%
% Bei zweistelligen Verben muss das Objekt Patiens sein, damit is promoviert werden kann. Kontrolle ist nicht nötig.
%
%   Aicke wurde von allen geliebt.
% * Die Lösung wurde von allen gewusst.
% * Das Problem wird von allen gekannt.
%
passive_aux_verb *>
  synsem:loc:cat:arg_st:hd:arg:loc:cont:key:passive:plus.

% alle Passivhilfsverben außer lassen und bekommen
simple_passive_aux_verb *>
 (%coherent_non_flip_raising_verb
  synsem:loc:cat:arg_st:[arg:loc:cat:comps:Comps|raise(Comps)]).

% werden führt keine relation ein.
simple_non_relational_passive_aux_verb *>
 (%
  synsem:loc:(cat:arg_st:hd:arg:loc:cont:Cont,
              cont:Cont)).


%agentive_passive_aux_verb *>
% (%simple_ppp_passive_aux_verb
%  rels:hd:agentive_passive_rel).


% werden Vorgangspassiv
werden_pas(Per,Num,TeMo) :=
 (@irregular_verb(Per,Num,TeMo),
  dtr:agentive_passive_aux_verb).


werden(Per,Num,TeMo) :=
  (@futur_aux_verb(Per,Num,TeMo)
  ;
   @werden_pas(Per,Num,TeMo)).

werden_pas(VForm) :=
  (@irregular_verb(VForm),
   synsem:loc:cat:head:auxf:sein,
   dtr:agentive_passive_aux_verb).

werden(VForm) :=
  @werden_pas(VForm).


%stative_passive_aux_verb *>
% (%simple_ppp_passive_aux_verb
%  rels:hd:stative_passive_rel).

stative_passive_aux_verb *>
% funktioniert noch nicht, weil "genug" die Aktionsart von "gearbeitet" auf accomplishment ändern muss.
  synsem:loc:(cat:(head:auxf:sein,
                   comps:hd:arg:loc:cont:aktionsart:accomplishment_or_achievement),
              cont:aktionsart:state),
  rels:[stative_passive_rel].

% sein Zustandspassiv
sein_pas(Per-per,Num-num,TeMo-temo) :=
  (@irregular_verb(Per,Num,TeMo),
  dtr:stative_passive_aux_verb).


sein_pas(VForm) :=
  (@irregular_verb(VForm),
   dtr:stative_passive_aux_verb).

% * Der Mann ist gestorben gewesen.
% * Der Mann hat geschlafen gehabt.
% * der das Buch gelesen gehabte Mann
% * der gestorben gewesene Mann
perfect_aux_verb *>
  (synsem:loc:cat:head:vform:not_ppp,
   rels:hd:perfect_rel).

haben_perfect *>
  synsem:loc:cat:(head:flip:Flip,
                  arg_st:hd:arg:loc:cat:head:(auxf:haben,
                                              flip:Flip)).

sein_perfect *>
  synsem:loc:cat:arg_st:hd:arg:loc:cat:head:auxf:sein.


% sein 
sein_perf(Per-per,Num-num,TeMo-temo) :=
  (@irregular_verb(Per,Num,TeMo),
   dtr:sein_perfect).

sein_perf(VForm) :=
  (@irregular_verb(VForm),
   dtr:sein_perfect).


zu_inf_verb_le *>
  (%non_flip_verb
   synsem:loc:cat:arg_st:hd:arg:loc:cat:head:vform:inf).

% bse-Verben sind immer Anhebungsverben
bse_inf_verb_le *>
  (%raising_verb
   %coherent_le
   synsem:loc:cat:arg_st:hd:arg:loc:cat:head:vform:bse).

ppp_inf_verb_le *>
  (%raising_verb
   %coherent_le
   synsem:loc:cat:arg_st:hd:arg:loc:cat:head:vform:ppp).

% Dativpassiv

fun promote_dat(+,-).
% Dative promotion changes syntactic case, preserving the argument's origin.
% The runtime alias does not identify the old dative SYNSEM with the new
% structural-case SYNSEM. It is used only by independent-argument LP checks.
promote_dat(List,Promoted) if
 (del((@np(dat,Ind),
       @pro_np_ref,
       arg:OldSynsem),List,Rest),
  append(raise(Rest),[(@np_str(Ind),
                       arg:NewSynsem)],Promoted),
  prolog(lp_argument_origins:relate(OldSynsem,NewSynsem))).

dative_passive_aux_verb *>
  (%non_flip_verb_stem
   synsem:loc:(cat:(head:auxf:haben,
                    arg_st:[(@argument,
                             arg:loc:(cat:comps:Comps,
                                      cont:Cont))
                           |promote_dat(Comps)]),
               cont:Cont)).

% Eroms, 1978: Zur Konversion der Dativphrasen, S. 385
%
% Weiter sind die Restriktionen bei geben zu prüfen. Gebe
% t nicht einfach lexikalische Konverse von bekommen, sondern
% ilexem im Paradigma dreisteiliger Verben, die im Aktiv
% Aktanten im Dativ aufweisen. Es wurde weiter oben (11.)
% igt, daß aus Gründen der System-Redundanz sich kein be-
% -Passiv bilden läßt.

% (51) Ich gebe dir das Buch.
% (52) Du bekommst das Buch von mir.

dative_passive_aux_verb *>
     synsem:loc:cont:key: @not(geben_rel).

% Modale Infinitive

% Der Mann hat das Buch zu lesen gehabt.
% Das Buch ist bis Montag zu lesen gewesen.
modal_zu_inf *>
 (synsem:loc:cat:head:aux:plus,      % den zu lesenden Aufsatz, aber * den zu lesen seienden Aufsatz
                                     % * den zu lesen habenden Aufsatz
  rels:[modal_rel]).

% * dass der Aufsatz gelesen zu werden haben wird = zu lesen sein wird
% * dass der aufsatz geschenkt zu bekommen sein wird
%
% Wenn das modale sein/haben finit ist, scheint es gerade so zu gehen:
%
% dass er den Aufsatz geschenkt zu bekommen hat = dass ihm der Aufsatz zu schenken ist
% Der Aufsatz hat gelesen zu werden.
% Dem Mann hat geholfen zu werden.
%
% dass der Aufsatz geschenkt zu bekommen ist ist ausgeschlossen, wenn "bekommen" kein DA hat.
%
% * der angelacht zu werden habende Affe
% 
% The constraint has to refer to the dtr since "sein" is an irregular verb and the VFORM of irregular verbs is not identified with the VFORM of the DTR.
% This is necessary since auxiliary flip verbs are VFORM bse in the daughter and VFORM ppp in the mother.
(dtr:modal_zu_inf,
 synsem:loc:cat:head:vform:non_fin) *>
  synsem:loc:cat:arg_st:hd:arg:loc:cat:head:aux:minus.

% Gelhaus 1977: Der modale Infinitiv
% Variante I: müssen
% Beispiele:
% Ich möchte betonen, daß Sie meinen Anweisungen zu befolgen haben
% Ich möchte betonen, daß Sie meinen Anweisungen befolgen müssen
%
% Variante I,1 nicht brauchen
%
% Du hast von mir nicht zu fürchten, dass
% Um die Außenpolitik hatte ich mich zu nächst nicht zu kümmern gehabt.
% Subsumiere ich hier unter "müssen".
% Um die Außenpolitik hatte ich mich zunächst nicht kümmern müssen.
%
% Variante I,2 nicht dürfen
% Er hat keine Zeit zu verlieren.
% Er darf keine Zeit verlieren.
%
% Variante I,3 sollen
%
% Wie die Bundesregierung den Akt zu vollziehen habe, schilderte
% Ich kann es nicht ausstehen, wenn man mir sagt, was ich zu empfinden habe.
%
% Variante II "er hat zu entscheiden"
%
% befugt, berechtigt sein
%
% Der Pilot hat allein zu entscheiden, ob er Passagiere mitnimmt.
%
% Hier "können".

% Variante III: "Er hat etwas zu bieten."
%
% Die Ärzte, die dem Stebernden keinen Himmel zu bieten haben, ...
% Was Bummel am neuen Bauernverein zu tadeln hatte
% Dabei hatten die Satelliten überhaupt erst nur zwei Drittel der Entweichungsgeschwindigkeit aufzuweisen.
%
% IV Idiomatische Wendungen

% Generated phrases: 28.
% Generation: 500.651 s CPU time.
% Chart: 10618 edges (3268 active, 7350 inactive).
%
% ->
%
% Generated phrases: 20.
% Generation: 203.774 s CPU time.
% Chart: 7610 edges (2662 active, 4948 inactive).

modal_haben *>
  rels:[müssen_sollen_rel]. % [können_müssen_sollen_rel].

% Er hat dem Mann zu helfen = Er muss dem Mann helfen.
(modal_haben,
 synsem:loc:cat:arg_st:hd:arg:loc:cont:key:helfen_rel) *>
 rels:hd:müssen_rel.

% Er hat das Buch zu lesen = Er muss/soll? das Buch lesen.
(modal_haben,
 synsem:loc:cat:arg_st:hd:arg:loc:cont:key:lesen_rel) *>
 rels:hd:müssen_sollen_rel.

  
% sein + zu
% Variante I können
% der noch heute in der Kirche zu sehen ist = gesehen werden kann
%
% Variante I, 1 dürfen
% auf Leon war nicht viel Hoffnung zu setzen
% als das auch nur auf vorübergehende Besserung zu hoffen gewesen wäre
%
% Variante II müssen
% Selbstverständlich ist auch eine Verständigungsmöglichkeit durch Sprechfunk vorzusehen.
%
% Variante II,1 nicht brauchen
%
% Deshalb ist eine schriftliche Einwilligung des betroffenen Patienten nur für gewisse Ausnahmefälle zu fordern.
%
% Variante II,2 nicht dürfen
%
% Und es ist nicht zu vergessen, dass …
%
% Variante II,3 sollen
%
% und zum Schluss wuisste niemand, wie das Erntefest zu feieren wäre
%
% Variante II,4 -wert/-würdig
%
% Für bemannte Raketen ist dies Methode weniger zu empfehlen.
%
% Variante III Viel ist da für Stachelschweine ohnehin nicht zu holen.
%
% Variante IV Es ist schön anzusehen.
%
% Variante V
%
% Variante VI idiomatische Wendungen

modal_sein *>
  synsem:loc:cat:head:(%aux:plus, bei modal_zu_inf            % den zu lesenden Aufsatz, aber * den zu lesen seienden Aufsatz
                       auxf:sein),
  rels:[dürfen_können_müssen_sollen_rel].

% Dem Mann ist zu helfen = Dem Mann muss/kann geholfen werden.
(modal_sein,
 synsem:loc:cat:arg_st:hd:arg:loc:cont:key:helfen_rel) *>
 rels:hd:können_müssen_rel.

% weil zu lachen ist -> weil gelacht werden muss
(modal_sein,
 synsem:loc:cat:arg_st:hd:arg:loc:cont:key:lachen_rel) *>
 rels:hd:müssen_rel.

% weil das Buch zu lesen ist -> weil das Buch gelesen werden muss/soll
% weil das Buch gut zu lesen ist -> kann
(modal_sein,
 synsem:loc:cat:arg_st:hd:arg:loc:cont:key:lesen_rel) *>
 rels:hd:können_müssen_sollen_rel.

% der zu lesende Aufsatz -> der Aufsatz, der zu lesen ist
(inf_part_derivation_lr,
 dtr:synsem:loc:cont:key:lesen_rel) *>
  rels:tl:hd:können_müssen_sollen_rel.

% der Affe, der anzulachen ist -> weil der Affe angelacht werden muss/soll
(modal_sein,
 synsem:loc:cat:arg_st:hd:arg:loc:cont:key:gerichtet_auf) *>
 rels:hd:müssen_sollen_rel.

% der anzulachende Affe
(inf_part_derivation_lr,
 dtr:synsem:loc:cont:key:gerichtet_auf) *>
  rels:tl:hd:müssen_sollen_rel.


sein_modal(Per-per,Num-num,TeMo-temo) :=
 (@irregular_verb(Per,Num,TeMo),
  dtr:modal_sein).

sein_modal(VForm) :=
  (@irregular_verb(VForm),
   dtr:modal_sein).


sein(Per-per,Num-num,TeMo-temo) :=
  ( @sein_pas(Per,Num,TeMo)
  ; @sein_perf(Per,Num,TeMo)
  ; @sein_modal(Per,Num,TeMo)).

sein(VForm) :=
  ( @sein_pas(VForm)
  ; @sein_perf(VForm)
  ; @sein_modal(VForm)).


% Position der eingebetteten Proposition in der Relation: Die Argumente sind durchnummeriert.
% Aicke versucht zu lachen.             versuchen_rel(arg1:Aicke, arg2:lachen)
% Aicke zwingt Conny zu lachen.         zwingen_rel(arg1:Aicke, arg2:Conny, arg3:lachen)
% Aicke verspricht (Conny), zu lachen.  versprechen_rel(arg1:Aicke, arg2:(Conny), arg3:lachen)
% Auch wenn das Dativobjekt von versprechen nicht ausgedrückt wird, ist die Proposition ARG3.
scopal_arg2_control :=
 (synsem:loc:cat:arg_st:hd:arg:loc:cont:ltop:LTop,
  rels:hd:arg2:LTop).

scopal_arg3_control :=
 (synsem:loc:cat:arg_st:hd:arg:loc:cont:ltop:LTop,
  rels:hd:arg3:LTop).

% Kontrollverben betten den Infinitiv semantisch ein
% und haben ein Subjekt.
control_verb *>
  (synsem:loc:cat:arg_st:(%ArgSt,
                          hd:arg:loc:cat:head:subj:hd: @pro_np),
   rels:[_]). %arg1:SubjInd
%  goal last(ArgSt,@np_str(SubjInd)). Aus Effizienzgründen wird das in den Macros unten gemacht.


% Das Subjekt des eingebetteten Verbs ist identisch mit dem ersten Argument der Relation (= Subjekt)
subj_control_verb *>
  (synsem:loc:cat:arg_st:hd:arg:loc:cat:head:subj:hd:arg:loc:cont:ind:SubjInd,
   rels:hd:arg1:SubjInd).

% Das Objekt des eingebetteten Verbs ist identisch mit dem zweiten Argument der Relation (= Objekt)
obj_control_verb *>
  (synsem:loc:cat:arg_st:hd:arg:loc:cat:head:subj:hd:arg:loc:cont:ind:ObjInd,
   rels:hd:arg2:ObjInd,
   @scopal_arg3_control).

  
% versuchen, versprechen
% sowohl für kohärente als auch für inkohärente Konstruktion
% Keep a name for the attraction result on the selected VP's CAT. Once an
% ordinary complement phrase is built, oc_prefix.pl can close this result
% before the selected VP's full COMPS list is known. This is the prefix of
% raised arguments; the governor's own fixed NP arguments remain separate.
% Removing the selected verb's own passive PP precedes argument attraction,
% exactly as in the original formulas. An empty result still permits spirits
% on the selected VP's COMPS list.
np_v_subj_zu_inf_control_verb *>
  (%zu_inf_subj_control_verb,
   synsem:loc:cat:arg_st:
     [(arg:(Embedded,
            loc:cat:(da:DA,
                     comps:Comps,
                     attracted_comps_:AC)))
      |append_matrix_arguments(Embedded,
                               (AC,attract_unrealized(without_own_passive_pp(DA,Comps))),
              [@np_str(SubjInd)])],
   rels:hd:arg1:SubjInd).

np_v_subj_control_verb(Relation,Aktionsart,Sort) :=
  (np_v_subj_zu_inf_control_verb,
   synsem:loc:cont:aktionsart:Aktionsart,
   rels:hd:(Relation,
            arg1:sort:Sort),
   @scopal_arg2_control).

% versprechen ohne Dativobjekt
np_v_subj_ditrans_control_verb(Relation,Aktionsart,Sort) :=
  (np_v_subj_zu_inf_control_verb,
   synsem:loc:cont:aktionsart:Aktionsart,
   rels:hd:(Relation,
            arg1:sort:Sort),
   @scopal_arg3_control).

/*
% Das wäre die Generalisierung, aber da wir ohnehin noch etwas über den Kasus sagen müssen, erfolgt das nur in den jeweiligen Verben
np_np_v_subj_zu_inf_control_verb *>
  (%zu_inf_control_verb,
   synsem:loc:cat:arg_st:[arg:loc:cat:(da:DA,comps:Comps)|append(attract_unrealized(without_own_passive_pp(DA,Comps)),[@np(ObjInd),@np_str])],
   rels:hd:arg2:ObjInd).
*/

np_np_v_subj_zu_inf_control_verb *>
  @scopal_arg3_control.

% ihm versprechen
np_np_v_subj_control_verb(Case,Relation,Aktionsart,Sort1,Sort2) :=
  (np_np_v_subj_zu_inf_control_verb,
   synsem:loc:cont:aktionsart:Aktionsart,
   synsem:loc:cat:arg_st:
     [(arg:(Embedded,
            loc:cat:(da:DA,
                     comps:Comps,
                     attracted_comps_:AC)))
      |append_matrix_arguments(Embedded,
                               (AC,attract_unrealized(without_own_passive_pp(DA,Comps))),
              [@np(Case,ObjInd),@np_str(SubjInd)])],
   rels:hd:(Relation,
            arg1:(SubjInd,
                  sort:Sort1),
            arg2:(ObjInd,
                  sort:Sort2))).

% zwingen
np_np_v_obj_control_verb(Relation,Aktionsart,Sort1,Sort2) :=
  (np_np_v_obj_zu_inf_control_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
   synsem:loc:cat:arg_st:
     [(arg:(Embedded,
            loc:cat:(da:DA,
                     comps:Comps,
                     attracted_comps_:AC)))
      |append_matrix_arguments(Embedded,
                               (AC,attract_unrealized(without_own_passive_pp(DA,Comps))),
              [@np_str(ObjInd),@np_str(SubjInd)])],
   rels:hd:(Relation,
            arg1:(SubjInd,
                  sort:Sort1),
            arg2:(ObjInd,
                  sort:Sort2))).

% erlauben
np_np_v_obj_control_verb(Case,Relation,Aktionsart,Sort1,Sort2) :=
  (np_np_v_obj_zu_inf_control_verb,
  synsem:loc:cont:aktionsart:Aktionsart,
   synsem:loc:cat:arg_st:
     [(arg:(Embedded,
            loc:cat:(da:DA,
                     comps:Comps,
                     attracted_comps_:AC)))
      |append_matrix_arguments(Embedded,
                               (AC,attract_unrealized(without_own_passive_pp(DA,Comps))),
              [@np(Case,ObjInd),@np_str(SubjInd)])],
   rels:hd:(Relation,
            arg1:(SubjInd,
                  sort:Sort1),
            arg2:(ObjInd,
                  sort:Sort2))).



% scheinen
coherent_subject_raising_verb(Relation) :=
 (non_flip_coherent_zu_inf_subj_raising_verb,
  rels:hd:Relation).


% beginnen
phase_verb(Relation) :=
 (phase_verb,
  rels:hd:Relation).

% lassen, sehen, hören
%   Den Sänger jodeln lässt der König.
%   Der König lässt den Mann den Wagen reparieren.
%   Der König lässt den Wagen repariert werden.
%   Den Wagen repariert lässt der König werden. (schräg)
% * Der Wagen repariert lässt der König werden.
% Delay the COMPS+SUBJ split until the embedded COMPS prefix is known.
% A known result length alone must not enumerate arbitrary prefix lengths
% while an extracted embedded head is still waiting for its filler.
% The list relation is unchanged; append_known_prefix already implements
% this evaluation order for raising verbs above. The old inner call was:
% raise(append(without_own_passive_pp(DA,Comps),Subj)).
% Example: "dass er ihn den Aufsatz lesen sah", current full vocabulary:
% isolated original: 120 s diagnostic timeout, no output, 95+196 edges;
% inner known-prefix: 72.848 s total CPU, including memory management,
% one weighted output. Raw generation completes in 153.589 s with all
% 12 historical outputs and no residues; all results independently rebuilt.
% Current weights explain the other 11 exclusions; this is not pruning them.
% 40 parse/MRS/residue controls and three AcI generation controls (12/18/48
% raw results, including future/perfect and extraction) remain unchanged.
aci_verb *>
 (synsem:loc:cat:arg_st:[(arg:(Embedded,
                              loc:cat:(head:subj:Subj,
                                       da:DA,
                                       comps:Comps)))
                         |append_matrix_arguments(Embedded,
                                                  raise(append_known_prefix(without_own_passive_pp(DA,Comps),Subj)),
                                                  [@np_str(Ind)])],
  rels:hd:arg1:Ind).

%aci_verb *>
% (synsem:loc:cat:arg_st:[(arg:loc:cat:(head:subj:Subj,
%                                       comps:Comps))|append(attract_unrealized(append(Comps,Subj)),[@np_str(Ind)])],
%  rels:hd:arg1:Ind).


aci_verb(Relation) :=
 (aci_verb,
  rels:hd:Relation).

aci_verb(Relation,Sort) :=
 (aci_verb,
  rels:hd:(Relation,
           arg1:sort:Sort)).

% the same as above but the embedded subject is not raised
% and the DA is required to contain a referential element

%   Dieses Buch läßt hoffen. -> sowohl belebte als auch unbelebte Subjekte möglich
% * Das Buch läßt die Theorie revidieren.
lassen_passive *>
  (synsem:loc:cat:arg_st:[(arg:(Embedded,
                              loc:cat:(da:[@pro_np_ref],
                                       comps:Comps)))
                         |append_matrix_arguments(Embedded,
                                                  raise(Comps),
                                                  [@np_str(Ind)])],
   rels:[(lassen_passive_rel,
          arg1:Ind)]).

lassen_passive(Sort) :=
  (lassen_passive,
   rels:hd:arg1:sort:Sort).

preposition_word *>
(%word,
 %non_scopal_le
 synsem:loc:cat:(head:(prep,
                       initial:plus),
                 spr:[], % otherwise the NP may map to the SPR
                 arg_st:[ (@argument_np_lex,
                           arg:nonloc:slash:[]) ] )).

comp_preposition *>
 (%preposition_word,
  %transparent_head_le % Shares IND and LTOP with argument.
  synsem:loc:cat:(head:case:Case,
                  arg_st:[arg:loc:cat:head:case:Case])).

comp_prep(PForm,Case) :=
 (comp_preposition,
  synsem:loc:cat:head:(pform:PForm,
                       case:morph_case:Case)).

/* falsch, denn modifizierende Adjektive haben eine Ereignisvariable:
der mit dem Stock spielende Affe
isect_modifier *>
 loc:(cat:head:(scopal:minus,
                mod:loc:cont:ind:Ind),
      cont:ind:Ind).
*/
isect_modifier *>
 synsem:loc:cat:head:scopal:minus.

n_modifier *>
 synsem:loc:cat:head:mod: @nbar.

% Das LBL wird vom Adjunkt im Schema beigesteuert.
% Adjektive und Adverbien
isect_modifier_le *>
(%non_scopal_le,
 %isect_modifier
 synsem:loc:cat:head:mod:loc:cont:ind:Ind,
 rels:[arg1:Ind]).


adj_stem *>
 (%spr_saturated_le & non_rel_le & underived_stem.
  synsem:loc:cat:head:adj).


% Nicht alle Adjektive haben ein Subjekt (mir ist warm),
% manche haben nicht mal ein Argument (weil offen ist)
isect_adj *>
 (%adj_stem
  synsem:loc:cat:(head:scopal:minus,
                  arg_st:last(@np_str(Ind))),
  rels:[arg1:Ind]).


% klug
np_adj *>
 (%isect_adj
  synsem:loc:cat:arg_st:[@np_str]).

np_adj(Relation) :=
 (np_adj,
  rels:hd:Relation).

% treu
np_np_adj *>
 (%isect_adj
  synsem:loc:cat:arg_st:[@np(Ind2),_],
  rels:hd:arg2:Ind2).

np_np_adj(Case,Relation) :=
 (np_np_adj,
  synsem:loc:cat:arg_st:hd: @np(Case,_Ind2),
  rels:hd:Relation).

np_pp_adj *>
 (%isect_adj
  synsem:loc:cat:arg_st:[@pp(Ind),_],
  rels:hd:arg2:Ind).

np_pp_adj(Pform,Case,Relation) :=
 (np_pp_adj,
  synsem:loc:cat:arg_st:hd: @pp(Pform,Case),
  rels:hd:Relation).



scopal_modifier_le *>
  (%ltop_lbl_le
   synsem:loc:cat:head:(mod:loc:cont:ltop:VLTop,
                        scopal:plus),
   rels:[arg1:Arg1],
   hcons:[(qeq,
           harg:Arg1,
           larg:VLTop)]).

% mutmaßlich(affe(x))
% Ist der Index ein event? Er ist jedenfalls nicht Argument von mutmaßlich.
scopal_adj *>
 (%adj_stem & scopal_modifier_le
  synsem:loc:(cat:(head:mod:loc:cont:ind:Ind,
                   arg_st:[@np_str(Ind)]),
              cont:ind:event)).

scopal_adj(Relation) :=
 (scopal_adj,
  rels:hd:Relation).

scopal_attr_adj(Case,Num,DType,Relation) :=
 (scopal_adj,
  @general_attr_adj(Case,genus,Num,DType),
  rels:[Relation]).

% angeblich
adj_v_modifier *>
 synsem:loc:cat:head:(mod:loc:cat:head:(adj_or_participle_or_verb,
                                        initial:minus),
                      pre_modifier:plus).

v_modifier *>
 synsem:loc:cat:head:mod:loc:cat:head:participle_or_verb.


adv_word *>
 synsem:loc:cat:head:adv.

% check
scopal_adv_word *>
  synsem:loc:(cat:head:mod:loc:cont:aktionsart:Aktionsart,
              cont:aktionsart:Aktionsart).


% wahrscheinlich
scopal_adv(Relation) :=
 (scopal_adv_word,
  rels:[Relation]).   

% Keine Aktionsart angegeben -> Aktionsart wird vom Kopf übernommen.
isect_adv(Relation) :=
 (isect_adv_word,
  synsem:loc:(cat:head:mod:loc:cont:aktionsart:Aktionsart,
              cont:aktionsart:Aktionsart),
  rels:[Relation]).

% Es ist genug gearbeitet. -> aus der activity wird ein accomplishment
isect_adv(Relation,Aktionsart) :=
 (isect_adv_word,
  synsem:loc:cont:aktionsart:Aktionsart,
  rels:[Relation]).

temp_adv(Relation) :=
  @isect_adv(Relation).

% noun und verb modifizierende Präpositionen außer Passiv von
relational_mod_preposition *>
 (%preposition_word,
  synsem:loc:(cat:(head:mod:loc:cont:ind:Ind,
                   arg_st:[ @np(Ind2) ] ),
              cont:ind:Ind),
  rels:[(arg1:Ind,
         arg2:Ind2)]).

noun_mod_preposition *>
 (%mod_preposition
  %isect_n_modifier_word
  synsem:loc:cat:head:pre_modifier:minus).

location_noun_mod_prep *>
 (%noun_mod_preposition
  synsem:loc:cat:arg_st:[ @np(dat,_) ] ).

location_noun_mod_prep(Relation) :=
 (location_noun_mod_prep,
  rels:hd:Relation).

location_verb_mod_prep *>
 (%verb_mod_preposition
  synsem:loc:cat:arg_st:[ @np(dat,_Ind2) ]).

location_verb_mod_prep(Relation) :=
 (location_verb_mod_prep,
  rels:hd:Relation).

% Nur Partizipien haben ein Element in DA. Echte Adjektive haben eine
% leere DA-Liste.
% Das Buch ist von allen zu lesen.
% Das Buch wurde von allen gelesen.
% Er liess das Buch von allen lesen.
% das von allen zu lesende Buch
% * das von dem Kind den Aufsatz lesende Kind
% finite Verben haben leere DA-Liste, auch wegen Koordination
passive_preposition *>
  (%verb_mod_preposition
   % scopal:minus
   synsem:loc:cat:(head:mod:loc:cat:da:[ @blocked_np_ref(Ind) ],
                   arg_st:[ @np(dat,Ind) ])).

complementizer_like_sign *>
 (%transparent_head_le
  %spr_saturated_le
  synsem:loc:cat:(head:initial:plus,
                  arg_st:[(@argument,
                           arg:(loc:cat:(head:(verb,
                                               vform:fin,
                                               initial:minus),
                                         spr:[],
                                         comps:list_of_spirits),
                                trace:minus)) ] )).

complementizer_word *>
 (%complementizer_like_sign
  synsem:loc:(cat:(head:comp,
                   arg_st:hd:arg:loc:cat:head:dsl:none),
              cont:ind:mode:assertion)).


/*
% blockiert Extraktion aus dass-Sätzen:
complementizer_word *>
  synsem:loc:cat:arg_st:hd:arg:nonloc:slash:e_list.

*/

complementizer(CForm) :=
 (complementizer_word,
  synsem:loc:cat:head:cform:CForm).



