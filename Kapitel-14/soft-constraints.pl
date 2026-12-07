% -*- coding: utf-8; mode: trale-prolog -*-
% Budgets und Strukturpräferenzen für Kapitel 14, übernommen aus Kapitel 17
% (soft-constraints.pl) mit den dortigen Gewichten. Die Elemente von ARG_ST
% sind hier SYNSEM-Objekte (in Kapitel 17 stehen sie unter ARG).
%
% Nicht übernommen, weil es die Typen oder Merkmale in Kapitel 14 noch nicht gibt:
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

% Keine Extraktion aus dass-Sätzen bei der Generierung.
%
% * Ein Einhorn glaubt jeder Affe, dass schläft.
% * Der Affe glaubt er, dass schläft.
soft_constraint('dass-CP-Insel',
    (complementizer_word,
     synsem:loc:cat:head:cform:dass),
    synsem:loc:cat:arg_st:hd:nonloc:slash:e_list,
    [apply(generation),penalty(hard)]).

% dass-Sätze bei besetzter rechter Satzklammer sind markiert.
%
%   Aicke glaubt, dass das Einhorn schläft.
% ? Aicke hat, dass das Einhorn schläft, geglaubt.
soft_constraint('dass im Mittelfeld',
    (head_complement_phrase,
     non_head_dtrs:hd:synsem:(loc:cat:head:cform:dass,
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
      non_head_dtrs:hd:synsem:loc:cat:head:verb, % (partielle) VP
      head_dtr:phon:tl:e_list),                  % nur das finite Verb
     [apply(generation),penalty(89)]).

% Jede nichtleere Verbalkomplexbildung kostet ein wenig.
soft_constraint('nonempty verbal-cluster step',
    (head_cluster_phrase,
     phon:ne_list),
    [apply(generation),penalty(1)]).

% Zusätzlich zu '* (P)VP V1 _', wenn das Vorfeld mindestens zwei Wörter hat.
%
% * Den Aufsatz gelesen wird.
soft_constraint('multiword PVP with empty remainder',
    (head_filler_phrase,
     non_head_dtrs:hd:(phon:tl:ne_list,
                       synsem:loc:cat:head:verb),
     head_dtr:phon:tl:e_list),
    [apply(generation),penalty(22)]).

% Nominativ in einer vorangestellten (P)VP: grammatisch, aber markiert.
%
% ? Der Aufsatz gelesen wurde in der Speisekammer.
soft_constraint('nominative in fronted VP',
    (head_complement_phrase,
     non_head_dtrs:hd:synsem:loc:cat:head:case:(case_type:str,   % Kopula-Argument kann lexikalischer Nominativ sein.
                                                morph_case:nom),
     head_dtr:synsem:loc:cat:head:vform:non_fin),
    [apply(generation),penalty(34)]).

% Zusätzlich für ein Pronomen.
soft_constraint('pronoun nominative in fronted VP',
    (head_complement_phrase,
     non_head_dtrs:hd:synsem:(loc:cat:head:case:(case_type:str,
                                                 morph_case:nom),
                              wclass:short),
     head_dtr:synsem:loc:cat:head:vform:non_fin),
    [apply(generation),penalty(33)]).

% Verbales Vorfeld mit leerem Mittelfeld: hinter dem finiten Verb stehen nur
% noch Verben. (In Kapitel 17 word_or_v_trace; hier ist die Verbspur ein word.)
%
% * Der Kran repariert ist gewesen.
soft_constraint('verbal fronting with empty Mittelfeld',
    (head_filler_phrase,
     non_head_dtrs:hd:synsem:loc:cat:head:verb,
     head_dtr:(phon:tl:ne_list,
               non_head_dtrs:hd:(head_cluster_phrase;word))),
    [apply(generation),penalty(89)]).

% Das Mittelfeld besteht nur aus einem einwortigen Adjunkt.
%
% * Dem Mann zu helfen scheint nicht zu sein.
soft_constraint('verbal fronting with one-word Mittelfeld',
    (head_filler_phrase,
     non_head_dtrs:hd:synsem:loc:cat:head:verb,
     head_dtr:non_head_dtrs:hd:(head_adjunct_phrase,
                                non_head_dtrs:hd:phon:(ne_list,tl:e_list),
                                head_dtr:(head_cluster_phrase;word))),
    [apply(generation),penalty(90)]).
