% -*- coding: utf-8; mode: trale-prolog -*-

:- ['../Gemeinsames/setup'].

% TDL signature input; TRALE supplies missing least upper bounds.
:- ale_flag(subintro,_,file).

% feature hiding and ordering
hidden_feat(dtrs).          % hide the dtrs attribute (shown by tree)
hidden_feat(head_dtr).      % hide the dtrs attribute (shown by tree)
hidden_feat(non_head_dtrs). % hide the dtrs attribute (shown by tree)
hidden_feat(dtr).           % hide the dtrs attribute (shown by tree)
hidden_feat(affix).         % hide the affix attribute 
hidden_feat(infl).          % hide the affix attribute 

% Binäres Merkmal, das aus Effizenzgründen verwendet wird.
% Sieht nicht gut aus in Demos ... =;-)
hidden_feat(trace).
hidden_feat(phrase).    % V1 ist eine unäre Projektion, keine Lexikonregel
                        % Koordinationen von Wörtern dürfen Töchter sein, echte Phrasen nicht.
                        % Da das Merkmal im Buch nicht eingeführt wurde, wird es nciht angezeigt.

hidden_feat(max_).

>>> phon.        % phon shall be shown first
>>> lbl.

head   <<< spr.
spr    <<< comps.
comps  <<< arg_st.

%gtop <<< ltop.
ltop <<< ind.

arg0 <<< rstr.
rstr <<< body.

loc <<< nonloc.
nonloc <<< lex.

synsem <<< rels.
rels   <<< hcons.
hcons  <<< dtrs.
hcons  <<< dtr.
dtr <<< affix.

arg0   <<< lindex.
lindex <<< rindex.
rindex <<< lhandle.
lhandle <<< rhandle.

%:- fs. print AVM after parsing
%:- nofs. % do not print feature structures after parsing

% display MRSes after each parse in the interactive mode.
:- mrs.

% send MRSes to utool for display
:- display_mrs.

% send MRSes to utool for scoping
:- scope_mrs.

% If a description that should be used for generation is produced from a chart edge,
% which pathes of the input sign shall be considered?
gen_pathes([[synsem,loc,cat,head]]).
% Preserve the category while allowing all grammatical cases.
gen_pathes_exclude([[synsem,loc,cat,head,case]]).
% Require complete results independently of the input valence.
gen_root_condition(@root).

syntactic_object(syntactic_sign).

ind_path([synsem,loc,cont,ind]).
% Just use h1 and add a qeq to the local top. This does not have any effect in Utool.
% gtop_path(implicit).

% Just print h1 and do not do anything else.
gtop_path(none).

ltop_path([synsem,loc,cont,ltop]).
cont_path([synsem,loc,cont]).
liszt_path([rels]).
hcons_path([hcons]).

% Generator: Die Verbspur bezieht Valenz und Semantik von einem ausgewaehlten
% Verb (auch einer Wortkoordination). Sie verbraucht dessen Relationen nicht
% ein zweites Mal. Die Quellbeschreibung entspricht der Tochter der V1-Regel.
generator_empty_anchor([synsem,loc,cat,head,dsl],[synsem,loc],
                       (synsem:(loc:cat:head:(verb,initial:minus),
                                phrase:minus,trace:minus))).

% Extraktionsspuren erhalten ihren LOC-Wert vom ausgewaehlten Filler.
% Das gilt auch fuer eine PP innerhalb einer NP (z.B. "von dessen Kind").
generator_empty_anchor([synsem,loc],[synsem,loc],
                       (synsem:(loc:cat:(spr:[],comps:[]),
                                nonloc:(slash:[],rel:ne_list),trace:minus))).

% Argument attraction: anchor verbal extraction traces before projecting
% empty clusters with an otherwise open COMPS list.
generator_empty_anchor([synsem,loc],[synsem,loc],
                       (synsem:(loc:cat:head:(verb,dsl:none),
                                nonloc:slash:[],trace:minus))).

% Gewöhnliche gesättigte Modifikatoren liefern den LOC-Wert der Spur
% (wie Kapitel 17, dort mit list_of_spirits statt []).
generator_empty_anchor([synsem,loc],[synsem,loc],
  synsem:(loc:cat:(head:modifier_head,
                   spr:[],comps:[]),
          nonloc:(slash:[],rel:[]),trace:minus)).

% Modifikator- und Verbspuren brauchen einen passenden sichtbaren Füller,
% bevor der Generator sie projiziert (Kapitel 17). Sonst werden unbestimmte
% leere Adjunkte beliebig kombiniert. Ohne die Angaben für Modifikatoren
% bricht "dass er ihn den Aufsatz lesen sah" nach 800 s ab, mit ihnen 39 s.
% Bei vielen Adverbialen kostet das etwas ("Oft gibt er nicht dem Affen den
% Stock.": 137 -> 165 s, gleiche Ausgaben).
generator_empty_anchor_required(
  synsem:(trace:extraction,loc:cat:head:modifier_head)).
generator_empty_anchor_required(
  synsem:(trace:extraction,loc:cat:head:verb)).

generator_valence_path([synsem,loc,cat,comps]).
% Verbale Valenz muss verankert sein, bevor der Generator eine leere
% Kategorie projiziert (Kapitel 17).
generator_valence_anchor_required(synsem:loc:cat:head:verb).

% Eine fertige zu-Infinitiv-Phrase, die nicht die ganze Eingabe abdeckt, muss
% später von einem Kopf mit zu-Infinitiv in ARG-ST selegiert werden
% (Kapitel 17; hier ohne ARG, die ARG-ST-Elemente sind SYNSEM-Objekte).
% Zusammen mit den beiden Angaben davor (Verbspur, verbale Valenz) z. B.
% "dass den Aufsatz zu lesen der Mann beginnt" 16 -> 7 s, "dass der Mann den
% Aufsatz zu lesen morgen beginnt" 37 -> 22 s, gleiche Ausgaben.
generator_phrase_selector_required(zu_infinitive,
    [type([synsem,loc,cat,head],verb),type([synsem,loc,cat,head,vform],inf)],
    [synsem,loc,cat,arg_st],
    [type([loc,cat,head],verb),type([loc,cat,head,vform],inf)]).

outscoped_feat(larg).
sc_arg_feat(harg).
scopable_description([@decl,@interrog,@ass_or_imp]).

quantifiers([udef_q,def_q,some_q,demonstrative_q,proper_q]).


% Optionaler Head-Movement-Filter: Implementierung in TRALE, Angaben hier.
% Einschalten: ale_flag(head_movement_filter,_,on).
% Ausschalten: ale_flag(head_movement_filter,_,off).
% Der Lizenzgeber muss vor der geprüften Kante stehen. Der Vergleich bindet
% die Kante nicht. Ohne Flag oder Konfiguration bleibt der Parser ungefiltert.
% Bei möglicher Koordination nicht filtern: koordinierte Köpfe können einen
% LOCAL-Wert beitragen, der in keinem einzelnen Lexikoneintrag vorkommt.
:- multifile parser_head_movement_filter/6.
parser_head_movement_filter(
  (synsem:(loc:cat:head:(verb,initial:minus,vform:fin),phrase:minus,trace:minus)),
  [synsem,loc],                         % Wert des lexikalischen Lizenzgebers
  [synsem,loc,cat,head,dsl], % zu lizenzierender Wert
  local, before, bypass(synsem:loc:cat:head:coord)).

% Personalpronomen haben keine eigene Relation. Ohne zusätzliche Abdeckung
% kann der Generator dasselbe Pronomen beliebig oft verwenden
% ([ihn,ihn,lesen], [er,er,lesen] bei "dass er ihn den Aufsatz lesen sah").
% Wie Kapitel 16/17: Jedes Personalpronomen deckt eine Generatorrelation mit
% seinem Index ab; RELS und MRS bleiben unverändert.
generator_rels_path([generator_rels]).
generator_extra_rels(FS,Extra) :-
   get_type(FS,Type),
   (Type \== 0,
    sub_type(pers_pronoun,Type)
    -> add_to(generator_pers_pronoun_rel,EP),ind_path(Path),gen_pathval(Path,FS,bot,Index,bot),
       gen_pathval([generator_index],EP,bot,Argument,bot),Argument=Index,Extra=[EP]
    ; Extra=[]).


