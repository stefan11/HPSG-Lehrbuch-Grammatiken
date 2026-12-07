% -*- coding: utf-8; mode: trale-prolog -*-
% Budgets und Strukturpräferenzen für Kapitel 8, übernommen aus Kapitel 17
% (soft-constraints.pl) mit den dortigen Gewichten. Es gibt noch kein SYNSEM,
% die Pfade beginnen beim Zeichen; die Elemente von ARG_ST sind Zeichen (in
% Kapitel 17 stehen sie unter ARG).
%
% Nicht übernommen, weil es die Typen oder Merkmale in Kapitel 8 noch nicht gibt:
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

% Wegen fehlender Typen oder Merkmale in Kapitel 8 nicht übernommen:
%   'dass-CP-Insel' (Merkmal nonloc, Merkmal slash)
%   '* nicht V1' (Typ head_filler_phrase)
%   '* (P)VP V1 _' (Typ head_filler_phrase)
%   'nonempty verbal-cluster step' (Typ head_cluster_phrase)
%   'multiword PVP with empty remainder' (Typ head_filler_phrase)
%   'nominative in fronted VP' (Merkmal case_type, Merkmal morph_case, Typ non_fin, Typ str)
%   'pronoun nominative in fronted VP' (Typ non_fin)
%   'verbal fronting with empty Mittelfeld' (Typ head_cluster_phrase, Typ head_filler_phrase)
%   'verbal fronting with one-word Mittelfeld' (Typ head_cluster_phrase, Typ head_filler_phrase)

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
