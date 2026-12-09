% -*- coding: utf-8; mode: trale-prolog -*-
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%   $RCSfile: oberfeldumstellung.pl,v $
%%  $Revision: 1.5 $
%%      $Date: 2006/02/26 18:08:11 $
%%     Author: Stefan Mueller (Stefan.Mueller@cl.uni-bremen.de)
%%    Purpose: Eine kleine Spielzeuggrammatik für die Lehre
%%   Language: Trale
%      System: TRALE 2.7.5 (release ) under Sicstus 3.12.0
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

:- multifile rule/2.
:- multifile '--->'/2.
:- multifile '*>'/2.
:- discontiguous '*>'/2.

% Diese Regel wird für Oberfeldumstellung benötigt, die im Buch
% nicht besprochen wird. Siehe Müller, 1999.

% Testen mit:   dass er das Buch wird lesen müssen
%               dass er das Buch wird haben lesen müssen


h_cl rule (head_cluster_phrase,
           non_head_dtrs:hd:synsem:loc:cat:head:flip:plus,
           dtrs:[HeadDtr,NonHeadDtr])
  ===>
sem_head> HeadDtr,
cat> NonHeadDtr.


% dass er das Lied hat singen dürfen
dürfen ---> @modal_flip_verb(dürfen_rel).
können ---> @modal_flip_verb(können_rel).
müssen ---> @modal_flip_verb(müssen_rel).
sollen ---> @modal_flip_verb(sollen_rel).
wollen ---> @modal_flip_verb(wollen_rel).


% Eine Verbspur steht im Verbalkomplex links vom regierenden Verb. Das
% verhindert unechte Mehrdeutigkeiten, wenn FLIP unterspezifiziert ist
% (optionale Oberfeldumstellung bei Modalverben in der bse-Form):
%   Das Buch lesen müssen glaube ich, dass er wird.
% Ausnahme ist „haben“, bei dem Oberfeldumstellung obligatorisch ist:
%   [Schlafen wollen]_i wird_j er [_j haben _i]
(head_cluster_phrase,
 dtrs:tl:hd:synsem:(nonloc:slash:hd:loc:cat:head:verb;
                    trace:extraction)) *> dtrs:hd:phon:hd: (a_ haben).
