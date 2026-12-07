% -*- coding: utf-8; mode: trale-prolog -*-
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%    Purpose: Linguistisch nicht signifikante Hacks
%%             zur Effizienzsteigerung/Terminierung
%%             bei der Generierung
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Übernommen aus Kapitel 16 (generator_speed.pl), soweit es die Typen und
% Merkmale in Kapitel 8 gibt.
% Nicht übernommen: Adjektivflexion (attr_adj_infl_lr), Füllerbeschränkungen
% (keine Kopf-Füller-Strukturen), Kasus an verbalen Argumenten (kein
% CASE_TYPE), np_str_speed (in le_macros.pl nicht benutzt).

:- multifile '*>'/2.
:- discontiguous '*>'/2.
:- multifile if/2.
:- discontiguous if/2.
:- multifile fun/1.
:- discontiguous fun/1.

% Die erste Relation in der RELS-Liste der zweiten Tochter muss eine Konjunktion sein.
coord_phrase *>
  dtrs:tl:hd:loc:cont:rels:hd:conjunction_rel.
