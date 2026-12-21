% -*- coding: utf-8; mode: trale-prolog -*-

:- ['../Gemeinsames/setup'].

:- ale_flag(quickcheck,_,on).   % statischer Regel-Quickcheck, siehe quickcheck.pl
quickcheck_paths([[loc,cat,head],[loc,cat,spr]]).

% TDL signature input; TRALE supplies missing least upper bounds.
:- ale_flag(subintro,_,file).

% feature hiding and ordering
hidden_feat(dtrs).          % hide the dtrs attribute (shown by tree)
hidden_feat(head_dtr).      % hide the dtrs attribute (shown by tree)
hidden_feat(non_head_dtrs). % hide the dtrs attribute (shown by tree)
hidden_feat(trace).
hidden_feat(phrase).

>>> phon.        % phon shall be shown first
>>> lbl.

head   <<< spr.
spr    <<< comps.
comps  <<< arg_st.

%gtop <<< ltop.
ltop <<< ind.
ind  <<< rels.
rels <<< hcons.
hcons  <<< dtrs.

arg0 <<< rstr.
rstr <<< body.

<<< domain.

%:- nofs. % do not print feature structures after parsing

% display MRSes after each parse in the interactive mode.
:- mrs.

% send MRSes to utool for display
:- display_mrs.

% send MRSes to utool for scoping
:- scope_mrs.

% If a description that should be used for generation is produced from a chart edge,
% which pathes of the input sign shall be considered?
gen_pathes([[loc,cat,head]]).
% Preserve the category while allowing all grammatical cases.
gen_pathes_exclude([[loc,cat,head,case]]).
% Require complete results independently of the input valence.
gen_root_condition(@root).

syntactic_object(sign).

ind_path([loc,cont,ind]).
% Just use h1 and add a qeq to the local top. This does not have any effect in Utool.
% gtop_path(implicit).

% Just print h1 and do not do anything else.
gtop_path(none).

ltop_path([loc,cont,ltop]).
cont_path([loc,cont]).
liszt_path([loc,cont,rels]).
hcons_path([loc,cont,hcons]).

% Prüfung der Lexikoneinträge. Geprüft werden die fertigen Einträge, also auch die
% Ergebnisse von Lexikonregeln. Es werden keine Werte ergänzt.
%   off   = keine Prüfung
%   on    = Warnungen, erst nachdem das ganze Lexikon geladen ist
%   error = Abbruch beim ersten fehlerhaften Eintrag, mit Datei und Zeile des Stammeintrags
%
% Format: lexical_valence_check(Auswahlpfad, Auswahltyp, Listenpfad, Prüfung).
% Geprüft werden nur Einträge, deren Wert am Auswahlpfad vom Auswahltyp oder einem Untertyp
% ist. Mit [] und bot wird jeder Eintrag geprüft. Prüfung `closed`: Die Liste am Listenpfad
% muss vollständig geschlossen sein, auch ihr Rest.
:- ale_flag(lexical_valence_checks,_,error).

% RELS und HCONS müssen geschlossen sein, sonst scheitert die Generierung. rels:hd:R legt nur das
% erste Element fest, rels:[R] die ganze Liste.
lexical_valence_check([],bot,[loc,cont,rels],closed).
lexical_valence_check([],bot,[loc,cont,hcons],closed).

% lexical_valence_exception(Typ, Listenpfad): Einträge dieses Typs werden für diesen
% Listenpfad nicht geprüft.
% Koordination: Ob es einen Quantor und eine qeq-Beschränkung gibt (NPen) oder nicht (Verben), steht
% erst fest, wenn die Konjunkte bekannt sind (coord_sem).
lexical_valence_exception(conj_word,[loc,cont,rels]).
lexical_valence_exception(conj_word,[loc,cont,hcons]).

outscoped_feat(larg).
sc_arg_feat(harg).
scopable_description([@decl,@interrog,@ass_or_imp]).

quantifiers([udef_q,def_q,some_q,demonstrative_q,proper_q]).

% Generator: Die Verbspur bezieht Valenz und Semantik von einem ausgewaehlten
% Verb (auch einer Wortkoordination). Sie verbraucht dessen Relationen nicht
% ein zweites Mal. Die Quellbeschreibung entspricht der Tochter der V1-Regel.
generator_empty_anchor([loc,cat,head,dsl],[loc],
                       (phrase:minus,trace:minus,
                        loc:cat:head:(verb,initial:minus))).

% Optionaler Head-Movement-Filter: Implementierung in TRALE, Angaben hier.
% Einschalten: ale_flag(head_movement_filter,_,on).
% Ausschalten: ale_flag(head_movement_filter,_,off).
% Der Lizenzgeber muss vor der geprüften Kante stehen. Der Vergleich bindet
% die Kante nicht. Ohne Flag oder Konfiguration bleibt der Parser ungefiltert.
% Bei möglicher Koordination nicht filtern: koordinierte Köpfe können einen
% LOCAL-Wert beitragen, der in keinem einzelnen Lexikoneintrag vorkommt.
:- multifile parser_head_movement_filter/6.
parser_head_movement_filter(
  (loc:cat:head:(verb,initial:minus,vform:fin),phrase:minus,trace:minus),
  [loc],                         % Wert des lexikalischen Lizenzgebers
  [loc,cat,head,dsl], % zu lizenzierender Wert
  local, before, bypass(loc:cat:head:coord)).


% Aus Kapitel 16 übernommen (Generatorkonfiguration).
% Ein Ergebnis mit denselben Wörtern wie ein früheres Ergebnis bei höchstens
% gleichen Strafpunkten wird nicht noch einmal ausgegeben (generator4.pl,
% gen_result_surface_redundant/2).
% Nicht übernommen: Mutter-Packen (generator_mother_*) und damit auch das
% Variantenpacken. Es bringt in den Kapiteln 8-15 keine Zeit und verliert in
% Kapitel 12 "Ich fetze." (Item 143): Zwei Kopf-Komplement-Kanten über "fetze"
% (V1-Phrase mit VP//V) haben dieselbe Mutter, die gespeicherte führt aber zu
% keinem Ergebnis (geprüft 07.12.2026).
generator_unique_surface_results.


% Aus Kapitel 16 übernommen (Generatorkonfiguration, Gruppe 2).
:- multifile generator_candidate_inventory/3, generator_candidate_filter/3.
:- multifile generator_lexical_parent_required/2.
:- discontiguous generator_candidate_filter/3,generator_lexical_parent_required/2.

% SORT-Werte in semantischen Indizes dürfen beim Generieren nicht
% spezifischer werden als in der Eingabe.
generator_no_semantic_specialization(anything).

% Keine Verbbewegung (V1-Regel) in intersektiven nominalen Modifikatorkontexten
% (Relativsätze sind verbfinal): Ein Kandidat, dessen LTOP mit dem LBL von
% mindestens zwei Eingabe-EPs mit nominalem ARG0 identisch ist, wird verworfen,
% ebenso die entsprechende Verbspur.
generator_label_context_exclusion(
    verb_initial_rule,
    [loc,cont,ltop],
    ep([arg0],index,[lbl])).
generator_anchor_context_exclusion(
    [loc,cat,head,dsl],
    [loc,cont,ltop],
    ep([arg0],index,[lbl])).

% Verbletzte finite Matrixprojektion kann keine V1/V2-Wurzel werden.
generator_candidate_filter(matrix_verb_final_phrase,early,
    [root_type([loc,cat,head,vform],fin),
     root_type([loc,cat,head,initial],plus),
     type([loc,cat,head,initial],minus),
     type([phrase],plus),
     type([loc,cat,head,vform],fin),
     type([loc,cat,head,dsl],none),
     same_as_input_root([loc,cont,ind]),
     type([loc,cat,head],verb)]).

% dass-CP als Wurzel: Die Matrix (Eingabeindex) wird nicht verbbewegt.
generator_candidate_filter(cp_matrix_movement,early,
    [root_type([loc,cat,head],comp),
     root_type([loc,cat,head,cform],dass),
     type([],verb_initial_rule),
     same_as_input_root([loc,cont,ind])]).
generator_candidate_filter(cp_matrix_verb_trace,early,
    [root_type([loc,cat,head],comp),
     root_type([loc,cat,head,cform],dass),
     type([loc,cat,head,dsl],local),
     type([loc,cat,head,vform],fin),
     type([loc,cat,head],verb),
     same_as_input_root([loc,cont,ind])]).


% Display abbreviations (Grale): tree labels, DOMAIN elements.
% Labels only inspect existing information; no linguistic constraint changes.
% DOMAIN elements are the daughters (shared signs). Projections keep their
% tree label and also show it beside the DOMAIN tags; other elements (e.g. the
% verbal complex) show the category of their LOCAL value there.
grale_abbreviation(
    (sign,Sign),
    with_tags(domain,abbreviate(projection,Sign))).

grale_abbreviation(
    (sign,loc:Local),
    at_feature_tags(domain,[abbreviate(category,Local)])).

% Projection labels for signs and DOMAIN elements.
grale_abbreviation_part(projection,
    (loc:cat:(head:(noun,case:Case),
              spr:[])),
    ['NP'(Case)]).

grale_abbreviation_part(projection,
    (loc:cat:(head:(noun,case:Case),
              spr:[_],
              comps:[])),
    ['\x0305\N'(Case)]).

grale_abbreviation_part(projection,
    (loc:cat:(head:(noun,case:Case),
              spr:[_],
              comps:ne_list)),
    ['N'(Case)]).

grale_abbreviation_part(projection,
    (loc:cat:head:(det,case:Case)),
    ['Det'(Case)]).

grale_abbreviation_part(projection,
    (loc:cat:(head:(comp_prep,
                    pform:PForm),
              comps:[])),
    ['PP'(PForm)]).

% Reusable abbreviations for LOCAL values in DOMAIN lists.
grale_abbreviation_part(category,
    cat:head:det,
    'Det').

grale_abbreviation_part(category,
    cat:head:adv,
    'Adv').

grale_abbreviation_part(category,
    cat:head:adj,
    'Adj').

grale_abbreviation_part(category,
    cat:head:comp,
    'C').

grale_abbreviation_part(category,
    cat:head:(noun,case:Case),
    'NP'(Case)).

grale_abbreviation_part(category,
    cat:head:(comp_prep,
              pform:PForm),
    'PP'(PForm)).

grale_abbreviation_part(category,
    cat:head:(verb,dsl:local),
    'VP//V').

grale_abbreviation_part(category,
    cat:head:vform:VForm,
    'V'(VForm)).
