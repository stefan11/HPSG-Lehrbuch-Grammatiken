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
:- discontiguous if/2.
:- multifile fun/1.
:- discontiguous fun/1.

% Koordination von verbalen Projektionen

% Wenn Verbletztverben nichts in DSL haben, kann man bei Koordination DSL gleich ausschließen.

conj_word *>
   (%relational_arg0_word,
    %nö non_scopal_le,
    %overt_word,
    %empty_rel_word
    synsem:loc:(cat:(head:(coord,
                           spec:(loc:(cat:Cat,
                                      cont:Cont1),
                                 nonloc:Nonloc,
                                 v2:V2)),
                     spr:[],
                     arg_st:[(loc:(cat:(Cat%,
                                        %head:dsl:none  % auskommentieren bei zyklischer Verbspur.
                                       ),
                                   cont:Cont2),
                                       % =\=LHandle\), % ohne das loopt Ein Affe nimmt einen Stock und ein Affe lacht.
                              nonloc:Nonloc,
                              v2:V2,
                              trace:minus)]),
                cont:Cont),
     rels:coord_sem(Cont1,Cont2,Cont,HCons),
     hcons:HCons).


/*
rels:[(lhandle:LH,
            rhandle:(RH,
                     =\=LH),  % Wenn zwei Verben zu V1-Verben werden, haben sie LBL und IND
                              % innerhalb ihrer DSL-Werte. Bei der Koordinatoin werden diese
                              % identifiziert. Der Dominanzgraph ist dann nicht wohlgeformt. Man
                              % kann die Analyse schon hier durch eine Ungleichheitsbedingung
                              % ausschließen. Hätte man den KEY in CONT, würden die beiden KEYs
                              % nicht kompatibel sein. Ausnahme: Schläft und schläft Aicke? Für
                              % diesen Fall hilft nur die Ungleichheitsbedingung.
            lindex:LI,
            rindex:RI)]).

*/

fun coord_sem(+,+,+,-,+).
%coord_sem(Cont1,Cont2,Cont,Rels,HCons)

coord_sem((Cont1,ind:Ind1),(Cont2,ind:Ind2),Cont,Rels,HCons) if
  when((Ind1=(index;event),
        Ind2=(index;event))
      ,undelayed_coord_sem(Cont1,Cont2,Cont,Rels,HCons)).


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
           ind:Ind0,
           ltop:ConjHandle,
           definiteness:Def),
         [(%und_rel
           lbl:ConjHandle,
           arg0:(Ind0,
                 ref,
                 per:third,
                 num:pl),
           lindex:(ref,     % * es-expl und er
                   Ind1),
           rindex:(ref,     % * er und es-expl
                   Ind2)
% In the case of nouns, it is not the handle of the noun that is plugged in here.          
%           ,l_handle:LHandle,
%           r_handle:RHandle
          ),
          (udef_q,        
           lbl:_QHandle,
           arg0:Ind0,
           rstr:Restr)          
          ],

         [(qeq,
           harg:Restr,
           larg:ConjHandle)]) if
  coord_definiteness(Def1,Def2,Def).

undelayed_coord_sem((ind:Ind1,
                     ltop:LHandle),
                    (ind:(event,
                          Ind2),
                     ltop:RHandle),
          (ind:Ind0,
           ltop:ConjHandle),
         [(%und_rel,
           lbl:ConjHandle,
           arg0:(Ind0,
                 event),
           lindex:Ind1,
           rindex:Ind2,
           lhandle:LHandle,
           rhandle:RHandle)
          ],
         []) if true.



% Definitheit koordinierter NPs (coord_phrase unten).
coord_definiteness(Def1,Def2,Def) if
  when((Def1=(definite;indefinite;universal;nonreferential;mixed_definiteness),
        Def2=(definite;indefinite;universal;nonreferential;mixed_definiteness)),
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
   rels:hd:Relation).

und ---> @conj_word(und_rel).

coord_phrase *>
  dtrs:[(phon:ne_list,
         synsem:trace:minus),
        synsem:trace:minus].

% Die Kombination aus Verbspur und Extraktionsspur ist trace:minus und wird
% oben nicht ausgeschlossen. "und" braucht ein overtes zweites Konjunkt
% (wie Kapitel 17). Sonst bildet der Generator z. B. Koordinationen ohne
% "und" mit leerem zweitem Konjunkt.
(head_complement_phrase,
 head_dtr:conj_word) *> non_head_dtrs:hd:phon:ne_list.

% Unklar warum bei EFD-Berechnungt 4 x conj y phrasen lizenziert werden.
%coord_phrase *>
%  dtrs:[phon:ne_list,phon:ne_list].

% Ohne diese Einschränkung könnten zwei V1-Verben koordiniert werden, es sollen aber erst die
% Verbletztverben koordiniert werden und dann die V1-Regel angewendet werden. Würde man das nicht
% machen, käme eine nicht wohlgeformte MRS heraus, denn die hooks der beiden Verben würden
% identifiziert, weil die CAT-Werte identifiziert werden und in denen ist der DSL drin und damit
% auch CONT.
(head_complement_phrase,
 dtrs:hd:synsem:loc:cat:head:coord) *> dtrs:tl:hd: @not(verb_initial_rule).

%coord_phrase *> dtrs:hd: @not(verb_initial_rule).

coord_phrase *>
  (synsem:(loc:(cat:Cat,
                cont:Cont),
           nonloc:Nonloc,
           v2:V2),
   dtrs:[synsem:(Spec,
                  loc:cat:Cat,
                  nonloc:Nonloc,
                  v2:V2),
         synsem:loc:(cat:(head:(coord,
                                spec:Spec),
                          comps:[]),
                     cont:Cont)]).

% Ist ein Argument beider Verben im Vorfeld, könnte die Spur in jedem Konjunkt stehen oder einmal
% neben der Koordination. Spuren von Argumenten, die gemeinsame Argumente der Koordination sein
% können, werden in Verbletztprojektionen innerhalb der Konjunkte ausgeschlossen. Damit wird der
% erste Satz eindeutig. Der zweite ist nicht betroffen, weil die Spuren innerhalb der dass-Sätze sind.
%
% Den Roman glaubt Aicke, dass er kennt und liebt.
% Den Roman glaubt Aicke, dass er kennt und dass er liebt.
%
% Die Konjunkte teilen SLASH, also genügt es, das erste zu prüfen. In Kapitel 16 leisten das die Spirits.
coord_phrase *>
  dtrs:[Dtr,_] goal no_extracted_arguments(Dtr).

fun no_extracted_arguments(-).
no_extracted_arguments(Dtr) if
  when( Dtr=(head_complement_phrase,
             synsem:loc:cat:head:(verb,
                                  initial:minus))
      , undelayed_no_extracted_arguments(Dtr) ).

undelayed_no_extracted_arguments((head_dtr:HeadDtr,
                                  non_head_dtrs:[synsem:trace:minus])) if
  no_extracted_arguments(HeadDtr).

x_conj_y rule (coord_phrase,
                  dtrs:[Dtr1,Dtr2])
  ===>
cat> Dtr1,
cat> Dtr2.
