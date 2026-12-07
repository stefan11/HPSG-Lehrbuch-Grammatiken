% -*- coding: utf-8; mode: trale-prolog -*-
% Budgets und Strukturpräferenzen für Kapitel 10, übernommen aus Kapitel 17
% (soft-constraints.pl) mit den dortigen Gewichten. Es gibt noch kein SYNSEM,
% die Pfade beginnen beim Zeichen; die Elemente von ARG_ST sind Zeichen (in
% Kapitel 17 stehen sie unter ARG).
%
% Nicht übernommen, weil es die Typen oder Merkmale in Kapitel 10 noch nicht gibt:
%   Partikelverben ('* Part V1'), Passiv und von-PP-Agens ('passive',
%   'von-PP ...', 'non-specific von jemandem PP', 'pronominal von PP',
%   'bekommen passive of dative-only verb'), AUX ('AcI embedding an auxiliary',
%   'stranded verb after fronted auxiliary'). 'VP embedding step' hat in
%   Kapitel 17 die Strafe 0 und fehlt hier.

:- dynamic soft_constraint/3, soft_constraint/4, soft_constraints_budget/2.
:- multifile soft_constraint/3, soft_constraint/4, soft_constraints_budget/2.
:- discontiguous soft_constraint/3, soft_constraint/4.

soft_constraints_budget(parsing,450).
soft_constraints_budget(generation,100).

% Wegen fehlender Typen oder Merkmale in Kapitel 10 nicht übernommen:
%   'nonempty verbal-cluster step' (Typ head_cluster_phrase)
%   'nominative in fronted VP' (Merkmal case_type, Merkmal morph_case, Typ non_fin, Typ str)
%   'pronoun nominative in fronted VP' (Typ non_fin)
%   'verbal fronting with empty Mittelfeld' (Typ head_cluster_phrase)
%   'verbal fronting with one-word Mittelfeld' (Typ head_cluster_phrase)

% Keine Extraktion aus dass-Sätzen bei der Generierung.
%
% * Ein Einhorn glaubt jeder Affe, dass schläft.
% * Der Affe glaubt er, dass schläft.
soft_constraint('dass-CP-Insel',
    (complementizer_word,
     loc:cat:head:cform:dass),
    loc:cat:arg_st:hd:nonloc:slash:e_list,
    [apply(generation),penalty(hard)]).

% dass-Sätze bei besetzter rechter Satzklammer sind markiert.
%
%   Aicke glaubt, dass das Einhorn schläft.
% ? Aicke hat, dass das Einhorn schläft, geglaubt.
soft_constraint('dass im Mittelfeld',
    (head_complement_phrase,
     non_head_dtrs:hd:(loc:cat:head:cform:dass,
                              trace:minus),
     head_dtr:phon:ne_list),
    [apply(generation),penalty(60)]).

% Bloßes "nicht" im Vorfeld. In Kapitel 17 über CONT:KEY nicht_rel, das es
% hier noch nicht gibt; deshalb über PHON.
%
% * Nicht gibt er dem Affen den Stock.
soft_constraint('* nicht V1',
    (head_filler_phrase,
     non_head_dtrs:hd:(word,
                       phon:[a_ nicht])),
    [apply(generation),penalty(267)]).

% Vorangestellte (partielle) VP, hinter dem finiten Verb steht nichts mehr.
%
% * Ein Lied gesungen wird.
soft_constraint('* (P)VP V1 _',
     (head_filler_phrase,
      non_head_dtrs:hd:loc:cat:head:verb, % (partielle) VP
      head_dtr:phon:tl:e_list),                  % nur das finite Verb
     [apply(generation),penalty(89)]).

% Zusätzlich zu '* (P)VP V1 _', wenn das Vorfeld mindestens zwei Wörter hat.
%
% * Den Aufsatz gelesen wird.
soft_constraint('multiword PVP with empty remainder',
    (head_filler_phrase,
     non_head_dtrs:hd:(phon:tl:ne_list,
                       loc:cat:head:verb),
     head_dtr:phon:tl:e_list),
    [apply(generation),penalty(22)]).
