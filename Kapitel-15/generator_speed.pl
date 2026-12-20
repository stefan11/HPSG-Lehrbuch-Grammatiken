% -*- coding: utf-8; mode: trale-prolog -*-
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%    Purpose: Linguistisch nicht signifikante Hacks
%%             zur Effizienzsteigerung/Terminierung
%%             bei der Generierung
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Übernommen aus Kapitel 16 (generator_speed.pl), soweit es die Typen und
% Merkmale in Kapitel 15 gibt.
% Nicht übernommen: Adjektivflexion (attr_adj_infl_lr), np_str_speed (in
% le_macros.pl nicht benutzt).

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

% Die erste Relation in der RELS-Liste der zweiten Tochter muss eine Konjunktion sein.
coord_phrase *>
  dtrs:tl:hd:rels:hd:conjunction_rel.

% Struktureller Kasus an verbalen Argumenten ist immer Nominativ oder
% Akkusativ. Diese notwendige Bedingung gilt schon vor der positionsabhängigen
% Kasuszuweisung, nom/acc wird hier nicht entschieden. Lexikalischer Kasus
% und Genitivzuweisung in nominalen Umgebungen bleiben frei.
%
% Gilt nicht für Extraktionsspuren: Ist der Füller eine Phrase (Zu lachen beginnen wird er.),
% bleibt ARG-ST offen und die Beschränkung würde für immer verzögert. Die Normalform für optional
% kohärente Verben (parser_coherence.pl) behält dann sicherheitshalber beide Analysen.
(word,
 synsem:(loc:cat:head:verb,
         trace:minus_or_vm)) *>
  synsem:loc:cat:arg_st:ArgSt goal generator_verbal_cases(ArgSt).

fun generator_verbal_cases(-).
generator_verbal_cases(Args) if
  when(Args=(e_list;ne_list),generator_verbal_cases_list(Args)).

generator_verbal_cases_list([]) if true.
generator_verbal_cases_list([H|T]) if
  when((H=loc:cat:head:(noun,case:case_type:(str;lex));
        H=loc:cat:head:(det;adj_or_verb;prep;comp;coord;relativizer;adv)),
       generator_verbal_case(H)),
  generator_verbal_cases(T).

generator_verbal_case(loc:cat:head:(noun,case:(case_type:str,
                                               morph_case:nom_or_acc))) if true.
generator_verbal_case(loc:cat:head:(noun,case:case_type:lex)) if true.
generator_verbal_case(loc:cat:head:(det;adj_or_verb;prep;comp;coord;relativizer;adv)) if true.
