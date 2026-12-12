% -*- coding: utf-8; mode: trale-prolog -*-
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%   $RCSfile: lexrules.pl,v $
%%  $Revision: 1.4 $
%%      $Date: 2005/03/03 15:11:24 $
%%     Author: Stefan Mueller (Stefan.Mueller@cl.uni-bremen.de)
%%    Purpose: Eine kleine Spielzeuggrammatik für die Lehre
%%   Language: Trale
%      System: TRALE 2.7.5 (release ) under Sicstus 3.12.0
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

:- multifile '--->'/2.
:- multifile ':='/2.
:- discontiguous ':='/2.
:- multifile rule/2.
:- multifile '*>'/2.
:- discontiguous '*>'/2.
:- multifile if/2.
:- multifile fun/1.

% Koordination von verbalen Projektionen

conj_word *>
    %relational_arg0_word,
    %nö non_scopal_le,
    loc:(cat:(head:(coord,
                    spec:loc:(cat:Cat,
                              cont:Cont1,
                              dsl:none)), % auskommentieren bei zyklischer Verbspur.,
              spr:[],
              arg_st:[(loc:(cat:Cat,
                            cont:Cont2,
                             % =\=LH\), % Nicht mehr nötig
                                % Wenn zwei Verben zu V1-Verben werden, haben sie LBL und IND
                                % innerhalb ihrer DSL-Werte. Bei der Koordinatoin werden diese
                                % identifiziert. Der Dominanzgraph ist dann nicht wohlgeformt. Man
                                % kann die Analyse schon hier durch eine Ungleichheitsbedingung
                                % ausschließen. Hätte man den KEY in CONT, würden die beiden KEYs
                                % nicht kompatibel sein. Ausnahme: Schläft und schläft Aicke? Für
                                % diesen Fall hilft nur die Ungleichheitsbedingung.
                             dsl:none),  % auskommentieren bei zyklischer Verbspur.,
                       trace:minus)]),
         cont:coord_sem(Cont1,Cont2)).


fun coord_sem(+,+,-).
%coord_sem(Cont1,Cont2,Cont)
% RELS und HCONS sind hier Teil von CONT.

coord_sem((Cont1,ind:Ind1),(Cont2,ind:Ind2),Cont) if
  when((Ind1=(index;event),
        Ind2=(index;event))
      ,undelayed_coord_sem(Cont1,Cont2,Cont)).


% What about scope of the quantifiers in the coordinated NP?
%
% Alle Studenten lesen ein Buch und eine Zeitung.
%
% exists x buch(x) exists y Zeitung(y) alle studenten lesen x+y.
%
% exists x buch(x) alle studenten exists y Zeitung(y) lesen x+y.

% The nominal case with `and' we get a plural Index
% Koordinierte NPs sind keine Pronomina (npro, Pollard & Sag 1994).
% Definitheit koordinierter NPs: Gleiche Konjunkte vererben ihren Wert.
% Verschiedene Konjunkte (auch mit einer schon gemischten Koordination)
% ergeben mixed_definiteness. Dafür gibt es keine Abfolgeregel;
% 'definite NP < nicht' gilt nur für rein definite Koordinationen.
undelayed_coord_sem((ind:Ind1,
                     definiteness:Def1),
                    (ind:(index,
                          Ind2),
                     definiteness:Def2),
          (npro,
           definiteness:Def,
           rels:[(%und_rel
                  lbl:ConjHandle, 
                  arg0:(Ind0,
                        per:third,
                        num:pl),
                  lindex:Ind1,
                  rindex:Ind2
% In the case of nouns, it is not the handle of the noun that is plugged in here.          
%           ,l_handle:LHandle,
%           r_handle:RHandle
                 ),
                 (udef_q,        
                  lbl:_QHandle,
                  arg0:Ind0,
                  rstr:Restr)          
                 ],
           hcons:[(qeq,
                   harg:Restr,
                   larg:ConjHandle)])) if
  coord_definiteness(Def1,Def2,Def).

% koordinierte Ereignisse
undelayed_coord_sem((ind:Ind1,
                     ltop:LHandle),
                    (ind:(event,
                          Ind2),
                     ltop:RHandle),
          (rels:[(%und_rel,
                  %lbl:ConjHandle, % Label und Index werden durch conj_word über Vererbung geteilt.
                  arg0:(%Ind0,
                        event),
                  lindex:Ind1,
                  rindex:Ind2,
                  lhandle:LHandle,
                  rhandle:RHandle)
                 ],
           hcons:[])) if true.


% Definitheit koordinierter NPs (coord_phrase unten).
coord_definiteness(Def1,Def2,Def) if
  when((Def1=(definite;indefinite;universal;mixed_definiteness),
        Def2=(definite;indefinite;universal;mixed_definiteness)),
       coord_definiteness_known(Def1,Def2,Def)).

coord_definiteness_known(definite,definite,definite) if true.
coord_definiteness_known(definite,indefinite,mixed_definiteness) if true.
coord_definiteness_known(definite,universal,mixed_definiteness) if true.
coord_definiteness_known(definite,mixed_definiteness,mixed_definiteness) if true.
coord_definiteness_known(indefinite,definite,mixed_definiteness) if true.
coord_definiteness_known(indefinite,indefinite,indefinite) if true.
coord_definiteness_known(indefinite,universal,mixed_definiteness) if true.
coord_definiteness_known(indefinite,mixed_definiteness,mixed_definiteness) if true.
coord_definiteness_known(universal,definite,mixed_definiteness) if true.
coord_definiteness_known(universal,indefinite,mixed_definiteness) if true.
coord_definiteness_known(universal,universal,universal) if true.
coord_definiteness_known(universal,mixed_definiteness,mixed_definiteness) if true.
coord_definiteness_known(mixed_definiteness,definite,mixed_definiteness) if true.
coord_definiteness_known(mixed_definiteness,indefinite,mixed_definiteness) if true.
coord_definiteness_known(mixed_definiteness,universal,mixed_definiteness) if true.
coord_definiteness_known(mixed_definiteness,mixed_definiteness,mixed_definiteness) if true.


conj_word(Relation) :=
  (conj_word,
   loc:cont:rels:hd:Relation).

und ---> @conj_word(und_rel).

coord_phrase *>
  dtrs:[(phon:ne_list,
         trace:minus),
        trace:minus].

% Die Kombination aus Verbspur und Extraktionsspur ist trace:minus und wird
% oben nicht ausgeschlossen. "und" braucht ein overtes zweites Konjunkt
% (wie Kapitel 17). Sonst bildet der Generator z. B. Koordinationen ohne
% "und" mit leerem zweitem Konjunkt.
(head_complement_phrase,
 head_dtr:conj_word) *> non_head_dtrs:hd:phon:ne_list.

coord_phrase *>
  (loc:(cat:Cat,
        cont:(ltop:LTop,
              ind:Ind,
              key:Key)),
   dtrs:[(Spec,
          loc:cat:Cat),
         (loc:(cat:(head:(coord,
                          spec:Spec),
                    comps:[]),
               cont:(ltop:LTop,
                     ind:Ind,
                     key:Key)))]).

% Koordinierte NPs sind keine Pronomina (npro). Die Definitheit bestimmt "und" in
% undelayed_coord_sem aus den CONT-Werten der Konjunkte; [und Y] übernimmt sie von
% "und", die Koordination von [und Y]. Den ganzen CONT-Wert kann man hier nicht
% teilen, weil CONT auch RELS und HCONS enthält.
(coord_phrase,
 loc:cat:head:noun) *>
  (loc:cont:(npro,definiteness:Def),
   dtrs:[_,loc:cont:definiteness:Def]).

(head_complement_phrase,
 loc:cat:head:(coord,
               spec:loc:cat:head:noun)) *>
  (loc:cont:definiteness:Def,
   head_dtr:loc:cont:definiteness:Def).

coord_phrase *> loc:dsl:none.

x_conj_y rule (coord_phrase,
                  dtrs:[Dtr1,Dtr2])
  ===>
cat> Dtr1,
cat> Dtr2.
