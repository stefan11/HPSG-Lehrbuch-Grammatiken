% -*- coding: utf-8; mode: trale-prolog -*-
% Kapitelspezifischer Teil der Linearisierungsdomäne DOMAIN (Kapitel 17).
% Der gemeinsame Teil steht in ../Gemeinsames/lp-domain.pl, die Reihenfolge
% der Elemente legen die Linearisierungsbeschränkungen in syntax.pl fest.

:- multifile '*>'/2.
:- discontiguous '*>'/2.
:- multifile if/2.
:- discontiguous if/2.

:- ['../Gemeinsames/lp-domain'].

% Ab Kapitel 11 beschreiben die LP-Regeln SYNSEM-Objekte.
lp_object(synsem:S,S) if true.

% Der Verbalkomplex bildet eine Einheit: [der Mann] [den Roman] [lesen wird].
% Er steht in verbletzten Projektionen immer rechts, Vergleiche mit seinen
% einzelnen Verben können keine Verletzung ergeben.
head_cluster_phrase *>
  (synsem:S,
   domain:[S]).

% Nicht kopfgesteuerte Phrasen bilden eine Einheit.
coord_phrase *>
  (synsem:S,
   domain:[S]).
rc *>
  (synsem:S,
   domain:[S]).
