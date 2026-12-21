% -*- coding: utf-8; mode: trale-prolog -*-

:- ['../Gemeinsames/setup'].

:- ale_flag(quickcheck,_,on).   % statischer Regel-Quickcheck, siehe quickcheck.pl
quickcheck_paths([[synsem,loc,cat,head],[synsem,loc,cat,head,dsl],[synsem,loc,cat,comps],
                  [synsem,trace],[synsem,loc,cat,head,initial],[synsem,nonloc,rel]]).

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

<<< domain.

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
lexical_valence_check([],bot,[rels],closed).
lexical_valence_check([],bot,[hcons],closed).

% lexical_valence_exception(Typ, Listenpfad): Einträge dieses Typs werden für diesen
% Listenpfad nicht geprüft.
% Koordination: Ob es einen Quantor und eine qeq-Beschränkung gibt (NPen) oder nicht (Verben), steht
% erst fest, wenn die Konjunkte bekannt sind (coord_sem).
lexical_valence_exception(conj_word,[rels]).
lexical_valence_exception(conj_word,[hcons]).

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

% Modalrelationen dürfen nicht spezifischer werden als die Eingabe.
generator_no_semantic_specialization(modal_rel).

% Tote Konjunkte (TRALE gen_conjunct_dead/1): Eine Kante innerhalb eines
% Konjunkts, die ein von beiden Konjunktköpfen selegiertes Argument schon
% realisiert, wird verworfen. Realisierer sind EPs mit dem Index unter ARG0
% oder, für Pronomen (generator_extra_rels/2), unter GENERATOR_INDEX.
generator_conjunct_index_path([generator_index]).

% Frühe Kongruenz für overte Artikel: Der Index unter SPEC ordnet das
% Bezugsnomen zu; verglichen wird der HEAD des Artikels mit der SPR-Anforderung
% des Nomens. Ein Kandidat entfällt nur, wenn alle indexgleichen Nomina
% unverträglich sind.
:- ale_flag(generator_lexical_agreement,_,on).
generator_lexical_agreement(
    overt_determiner,
    [synsem,loc,cat,head,spec,loc,cont,ind],
    [synsem,loc,cat,head],
    synsem:loc:cat:(head:noun,spr:ne_list),
    [synsem,loc,cont,ind],
    [synsem,loc,cat,spr,hd,loc,cat,head]).

% Keine Verbbewegung in intersektiven nominalen Modifikatorkontexten
% (Relativsätze sind verbfinal): Ein Kandidat, dessen LTOP mit dem LBL von
% mindestens zwei Eingabe-EPs mit nominalem ARG0 identisch ist, wird verworfen,
% ebenso die entsprechende Verbspur.
generator_label_context_exclusion(
    verb_movement_rule,
    [synsem,loc,cont,ltop],
    ep([arg0],index,[lbl])).
generator_anchor_context_exclusion(
    [synsem,loc,cat,head,dsl],
    [synsem,loc,cont,ltop],
    ep([arg0],index,[lbl])).

% Verbletzte finite Matrixprojektion kann keine V1/V2-Wurzel werden.
generator_candidate_filter(matrix_verb_final_phrase,early,
    [root_type([synsem,loc,cat,head,vform],fin),
     root_type([synsem,loc,cat,head,initial],plus),
     type([synsem,loc,cat,head,initial],minus),
     type([synsem,phrase],plus),
     type([synsem,loc,cat,head,vform],fin),
     type([synsem,loc,cat,head,dsl],none),
     same_as_input_root([synsem,loc,cont,ind]),
     type([synsem,loc,cat,head],verb)]).

% dass-CP als Wurzel: Die Matrix (Eingabeindex) wird nicht verbbewegt.
generator_candidate_filter(cp_matrix_movement,early,
    [root_type([synsem,loc,cat,head],comp),
     root_type([synsem,loc,cat,head,cform],dass),
     type([],verb_movement_rule),
     same_as_input_root([synsem,loc,cont,ind])]).
generator_candidate_filter(cp_matrix_verb_trace,early,
    [root_type([synsem,loc,cat,head],comp),
     root_type([synsem,loc,cat,head,cform],dass),
     type([synsem,loc,cat,head,dsl],local),
     type([synsem,loc,cat,head,vform],fin),
     type([synsem,loc,cat,head],verb),
     same_as_input_root([synsem,loc,cont,ind])]).

% Infinite Verben (bse/zu-Infinitiv) brauchen bei finiter Wurzel oder
% dass-CP einen lexikalischen Selektor.
cp_root_parent_contract :-
 gen_cf_rules(early,Rules),memberchk(cp_matrix_movement-_,Rules).
noninfinitival_root_contract :-
 (gen_candidate_root_type([synsem,loc,cat,head,vform],fin)
  ;cp_root_parent_contract),!.
generator_lexical_parent_required(
 selector([type([synsem,loc,cat,head],verb),type([synsem,loc,cat,head,vform],bse)]),
 head([synsem,loc,cat,head],verb)) :- noninfinitival_root_contract.
generator_lexical_parent_required(
 selector([type([synsem,loc,cat,head],verb),type([synsem,loc,cat,head,vform],inf)]),
 head([synsem,loc,cat,head],verb)) :- noninfinitival_root_contract.
generator_lexical_parent_required(
 selector([type([synsem,loc,cat,head],verb),type([synsem,loc,cat,head,vform],bse_or_inf)]),
 head([synsem,loc,cat,head],verb)) :- noninfinitival_root_contract.

% Distributive Tempus-/Modussemantik bei verbaler Koordination.
generator_distributive_relation(temo,conjunction_rel).
generator_distributive_operator(temo,[lbl],[arg0],[arg1]).
generator_distributive_conjunction(conjunction_rel,[lbl],[arg0],[[lhandle],[rhandle]],[[lindex],[rindex]]).

% Semantisch leeres Präpositions-zu braucht eine passende PFORM-Selektion.
:- ale_flag(generator_lexical_selection,_,on).
generator_lexical_selection(
    (comp_preposition,synsem:loc:cat:head:pform:zu_pform),
    bot,[synsem,loc,cat,arg_st],
    [[synsem,loc,cat,head,pform]-[loc,cat,head,pform]]).

% Kongruenz finiter Verben: Eine Form für 1./2. Person bzw. Plural braucht
% einen passenden nominalen Lieferanten (oder nominale Koordination).
generator_candidate_inventory(nominal_person_number,
    [type([synsem,loc,cat,head],noun)],
    [[synsem,loc,cont,ind,per],[synsem,loc,cont,ind,num]]).
generator_candidate_filter(first_singular_support,initial,
    [type([synsem,loc,cat,head,vform],fin),
     type([affix,per],first),type([affix,num],sg),
     unsupported(nominal_person_number,[[affix,per],[affix,num]])]).
generator_candidate_filter(second_singular_indicative_support,initial,
    [type([synsem,loc,cat,head,vform],fin),
     type([affix,num],sg),
     type([affix,per],second),
     type([affix,temo],ind_conj),
     unsupported(nominal_person_number,[[affix,per],[affix,num]])]).
generator_candidate_filter(plural_indicative_support_without_nominal_coordination,initial,
    [type([synsem,loc,cat,head,vform],fin),
     type([affix,num],pl),
     type([affix,temo],ind_conj),
     no_input_type(conjunction_n_rel),
     unsupported(nominal_person_number,[[affix,per],[affix,num]])]).

% Aktive finite Formen von sehen/glauben: ARG1 ist das Subjekt; Person und
% Numerus müssen zur Eingabe passen.
generator_candidate_filter(active_seeing_person_agreement,initial,
    [type([synsem,loc,cat,head,vform],fin),
     type([dtr],aci_verb),
     type([dtr,rels,hd],sehen_rel),
     unsupported_covered_value(sehen_rel,[arg1,per],[affix,per])]).
generator_candidate_filter(active_seeing_number_agreement,initial,
    [type([synsem,loc,cat,head,vform],fin),
     type([dtr],aci_verb),
     type([dtr,rels,hd],sehen_rel),
     unsupported_covered_value(sehen_rel,[arg1,num],[affix,num])]).
generator_candidate_filter(active_believing_person_agreement,initial,
    [type([synsem,loc,cat,head,vform],fin),
     type([dtr],glauben_denken_verb),
     type([dtr,rels,hd],glauben_rel),
     unsupported_covered_value(glauben_rel,[arg1,per],[affix,per])]).
generator_candidate_filter(active_believing_number_agreement,initial,
    [type([synsem,loc,cat,head,vform],fin),
     type([dtr],glauben_denken_verb),
     type([dtr,rels,hd],glauben_rel),
     unsupported_covered_value(glauben_rel,[arg1,num],[affix,num])]).

% Infinite Wörter brauchen bei finiter Wurzel einen lexikalischen Elternteil.
generator_lexical_parent_required(bse_verb_infl_lr,
    head([synsem,loc,cat,head],verb)) :-
    gen_candidate_root_type([synsem,loc,cat,head,vform],fin).
generator_lexical_parent_required(inf_verb_infl_lr,
    head([synsem,loc,cat,head],verb)) :-
    gen_candidate_root_type([synsem,loc,cat,head,vform],fin).
generator_lexical_parent_required(bse_verb_infl_lr,
 head([synsem,loc,cat,head],verb)) :- cp_root_parent_contract.
generator_lexical_parent_required(inf_verb_infl_lr,
 head([synsem,loc,cat,head],verb)) :- cp_root_parent_contract.


% Display abbreviations (Grale): tree labels, DOMAIN elements, SLASH categories.
% Labels only inspect existing information; no linguistic constraint changes.
% Tree labels; the same labels apply to SYNSEM objects in DOMAIN lists.
grale_abbreviation(
    synsem:Synsem,
    abbreviate(projection,Synsem)).

% DOMAIN elements are shared SYNSEM objects (tags); at_feature_tags shows the
% labels beside the tags. Projections receive the tree labels,
% other elements (e.g. the verbal complex) the category of their LOCAL value.
grale_abbreviation(
    (synsem,Synsem),
    at_feature_tags(domain,abbreviate(projection,Synsem))).

grale_abbreviation(
    (synsem,loc:Local,nonloc:slash:Slash),
    at_feature_tags(domain,[abbreviate(category,Local),suffixes('/',category,Slash)])).

% LOCAL values in SLASH lists.
grale_abbreviation(
    (local,Local),
    at_feature(slash,abbreviate(category,Local))).

% Projection labels for signs and DOMAIN elements.
grale_abbreviation_part(projection,
    (not(trace:extraction),
     loc:cat:(head:(noun,case:morph_case:Case),
              spr:[]),
     nonloc:slash:Slash),
    ['NP'(Case),suffixes('/',category,Slash)]).

grale_abbreviation_part(projection,
    (not(trace:extraction),
     loc:cat:(head:(noun,case:morph_case:Case),
              spr:[_],
              comps:[]),
     nonloc:slash:Slash),
    ['\x0305\N'(Case),suffixes('/',category,Slash)]).

grale_abbreviation_part(projection,
    (not(trace:extraction),
     loc:cat:(head:(noun,case:morph_case:Case),
              spr:[_],
              comps:ne_list),
     nonloc:slash:Slash),
    ['N'(Case),suffixes('/',category,Slash)]).

grale_abbreviation_part(projection,
    (loc:cat:head:(det,case:morph_case:Case),
     nonloc:slash:Slash),
    ['Det'(Case),suffixes('/',category,Slash)]).

grale_abbreviation_part(projection,
    (loc:cat:(head:(comp_prep,
                    pform:PForm),
              comps:[]),
     nonloc:slash:Slash),
    ['PP'(PForm),suffixes('/',category,Slash)]).

% Reusable abbreviations for LOCAL values in DOMAIN and SLASH lists.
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
    cat:head:(noun,case:(case_type:str,
                           morph_case:nom)),
    'NP'(snom)).

grale_abbreviation_part(category,
    cat:head:(noun,case:(case_type:str,
                           morph_case:gen)),
    'NP'(sgen)).

grale_abbreviation_part(category,
    cat:head:(noun,case:(case_type:str,
                           morph_case:acc)),
    'NP'(sacc)).

grale_abbreviation_part(category,
    cat:head:(noun,case:(case_type:lex,
                           morph_case:nom)),
    'NP'(lnom)).

grale_abbreviation_part(category,
    cat:head:(noun,case:(case_type:lex,
                           morph_case:gen)),
    'NP'(lgen)).

grale_abbreviation_part(category,
    cat:head:(noun,case:(case_type:lex,
                           morph_case:dat)),
    'NP'(ldat)).

grale_abbreviation_part(category,
    cat:head:(noun,case:(case_type:lex,
                           morph_case:acc)),
    'NP'(lacc)).

grale_abbreviation_part(category,
    cat:head:(noun,case:case_type:str),
    'NP'(str)).

grale_abbreviation_part(category,
    cat:head:(noun,case:morph_case:Case),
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
