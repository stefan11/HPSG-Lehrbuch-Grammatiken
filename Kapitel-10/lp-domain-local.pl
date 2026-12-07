% -*- coding: utf-8; mode: trale-prolog -*-
% Kapitelspezifischer Teil der Linearisierungsdomäne DOMAIN (Kapitel 10).
% Der gemeinsame Teil steht in ../Gemeinsames/lp-domain.pl, die Reihenfolge
% der Elemente legen die Linearisierungsbeschränkungen in syntax.pl fest.

:- multifile '*>'/2.
:- discontiguous '*>'/2.
:- multifile if/2.
:- discontiguous if/2.

:- ['../Gemeinsames/lp-domain'].

% Kapitel 8-10: kein SYNSEM, die LP-Regeln beschreiben das Zeichen selbst.
% Ein Wort steht damit in seiner eigenen Domäne (zyklische Struktur).
lp_object(S,S) if true.

% Nicht kopfgesteuerte Phrasen und die V1-Regel (hier eine Phrase) bilden eine Einheit.
coord_phrase *>
  (S,
   domain:[S]).
verb_initial_rule *>
  (S,
   domain:[S]).
