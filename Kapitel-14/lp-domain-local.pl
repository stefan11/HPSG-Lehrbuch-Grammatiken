% -*- coding: utf-8; mode: trale-prolog -*-
% Kapitelspezifischer Teil der Linearisierungsdomäne DOMAIN (Kapitel 14).
% Der gemeinsame Teil steht in ../Gemeinsames/lp-domain.pl, die Reihenfolge
% der Elemente legen die Linearisierungsbeschränkungen in syntax.pl fest.

:- multifile '*>'/2.
:- discontiguous '*>'/2.
:- multifile if/2.
:- discontiguous if/2.

:- ['../Gemeinsames/lp-domain'].

% Ab Kapitel 11 beschreiben die LP-Regeln SYNSEM-Objekte.
lp_object(synsem:S,S) if true.

% Nicht kopfgesteuerte Phrasen bilden eine Einheit.
coord_phrase *>
  (synsem:S,
   domain:[S]).
rc *>
  (synsem:S,
   domain:[S]).
