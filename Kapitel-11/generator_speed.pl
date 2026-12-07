% -*- coding: utf-8; mode: trale-prolog -*-
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%    Purpose: Linguistisch nicht signifikante Hacks
%%             zur Effizienzsteigerung/Terminierung
%%             bei der Generierung
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Übernommen aus Kapitel 16 (generator_speed.pl), soweit es die Typen und
% Merkmale in Kapitel 11 gibt.
% Nicht übernommen: Adjektivflexion (attr_adj_infl_lr), Koordination (RELS der
% zweiten Tochter; zusammen mit der unären V1-Regel, die hier noch eine Phrase
% ist, terminiert damit die Kompilierung der Regeln (EFD) nicht; ab Kapitel 14
% ist V1 eine Verbbewegungsregel und die Beschränkung wieder dabei),
% Kasus an verbalen Argumenten (kein CASE_TYPE), np_str_speed (in le_macros.pl
% nicht benutzt).

:- multifile '*>'/2.
:- discontiguous '*>'/2.
:- multifile if/2.
:- discontiguous if/2.
:- multifile fun/1.
:- discontiguous fun/1.

% Füller sind Adverbien, Verben, Nomina, Präpositionen oder Komplementierer.
head_filler_phrase *> dtrs:hd:synsem:loc:cat:head:(adv;verb;noun;prep;comp).

% Stimmt nicht für mehrfache Vorfeldbesetzung.
(head_filler_phrase,
 dtrs:hd:synsem:loc:cat:head:(verb,
                              vform:fin)) *> dtrs:hd:synsem:loc:cat:comps:[].

head_filler_phrase *> dtrs:hd:synsem:loc:cat:spr:[].

(head_filler_phrase,
 dtrs:hd:synsem:loc:cat:head:prep) *> dtrs:hd:synsem:loc:cat:comps:[].
