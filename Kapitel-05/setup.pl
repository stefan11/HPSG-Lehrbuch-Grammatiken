% -*- coding: utf-8; mode: trale-prolog -*-

:- ['../Gemeinsames/setup'].

% TDL signature input; TRALE supplies missing least upper bounds.
:- ale_flag(subintro,_,file).

% -*-trale-prolog-*-

% feature hiding and ordering
hidden_feat(dtrs).          % hide the dtrs attribute (shown by tree)
hidden_feat(head_dtr).      % hide the dtrs attribute (shown by tree)
hidden_feat(non_head_dtrs). % hide the dtrs attribute (shown by tree)

>>> phon.        % phon shall be shown first
>>> lbl.

head   <<< spr.
spr    <<< comps.
comps  <<< arg_st.
comps  <<< head_dtr.
head_dtr <<< non_head_dtrs.
non_head_dtrs <<< dtrs.

%gtop <<< ltop.
ltop <<< ind.
ind  <<< rels.
rels <<< hcons.

arg0 <<< rstr.
rstr <<< body.

%:- nofs. % do not print feature structures after parsing

% display MRSes after each parse in the interactive mode.
:- mrs.

% send MRSes to utool for display
:- display_mrs.

% send MRSes to utool for scoping
:- scope_mrs.

% If a description that should be used for generation is produced from a chart edge,
% which pathes of the input sign shall be considered?
gen_pathes([[cat,head]]).
% Preserve the category while allowing all grammatical cases.
gen_pathes_exclude([[cat,head,case]]).
% Require complete results independently of the input valence.
gen_root_condition(@root).

syntactic_object(sign).
ind_path([cont,ind]).
% Just print h1 and do not do anything else.
gtop_path(none).
cont_path([cont]).
liszt_path([cont,rels]).
hcons_path([cont,hcons]).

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
lexical_valence_check([],bot,[cont,rels],closed).
lexical_valence_check([],bot,[cont,hcons],closed).
%pos_path([cat,head]).

outscoped_feat(larg).
sc_arg_feat(harg).
scopable_description([@decl,@interrog,@ass_or_imp]).

quantifiers([udef_q,def_q,some_q,demonstrative_q,proper_q]).
