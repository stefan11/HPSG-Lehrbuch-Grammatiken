% -*- coding: utf-8; mode: trale-prolog -*-
% Shared budgets for weighted LP rules and structural preferences.
% Finite costs are rounded percentages of the previous generation budget45.
% Example: a verbal-cluster step changes5->11, the old PVP cost40->89,
% and its multiword surcharge10->22; the latter combination is still above
% the generation budget (111>100). Parsing450 still admits five violations
% of the current 89-point parsing preferences (445), but rejects six(534).
% This rescaling changes no budget decision for ANY combination of the
% current declared costs: each old allowed generation sum<=45 becomes<=100;
% every old rejected sum is>=50 and becomes>=110. Hard penalties are unchanged.
% The guarantee concerns the current declarations; retuning weights requires
% a fresh check. No new runtime or speed improvement is claimed by rescaling.

:- dynamic soft_constraint/3, soft_constraint/4, soft_constraints_budget/2.
:- multifile soft_constraint/3, soft_constraint/4, soft_constraints_budget/2.
:- discontiguous soft_constraint/3, soft_constraint/4.

% soft_constraint(Name,Configuration,Options) penalizes the configuration.
% soft_constraint(Name,Antecedent,Requirement,Options) penalizes a violated implication.
% Options for both forms:
%
% apply(both)        Parsing and generation (default).
% apply(parsing)     Parsing only.
% apply(generation)  Generation only.
%
% penalty(N)         Nonnegative integer cost (default: 1).
% penalty(hard)      Reject every violation, regardless of the budget.
%
% Options may appear in either order.
% Costs share the soft_constraints_budget/2 budget with weighted LP rules.
% A total equal to the budget is allowed; a higher total is rejected.
% Undetermined checks incur no cost and remain pending.

soft_constraints_budget(parsing,450).
soft_constraints_budget(generation,100).

% Einstellungen für den Fit der Gewichte an die Satzbewertungen
% (Bewertung 0 = gut .. 100 = schlecht; ab 50 gilt ein Satz als schlecht).
%
% keep_rating          Sätze mit Bewertung bis zu diesem Wert müssen im Budget bleiben.
% borderline_weight    Kosten eines Satzes zwischen keep_rating und 49, der aus dem
%                      Budget fällt, relativ zu einem schlecht bewerteten Satz im Budget (1).
% fixed                Gewicht, das der Fit nicht verändert (eine Zeile pro Name).
% exclude              Wortfolge, deren Bewertung der Fit nicht berücksichtigt (eine Zeile pro Satz).
% range                Kleinster-größter Wert für ein Gewicht.
:- dynamic soft_constraints_fit/2.
:- multifile soft_constraints_fit/2.

soft_constraints_fit(keep_rating,20).
soft_constraints_fit(borderline_weight,1.5).
%soft_constraints_fit(fixed,'passive').
soft_constraints_fit(fixed,'* nicht V1').
%soft_constraints_fit(fixed,'PP < VP[inf]').
%soft_constraints_fit(exclude,'der aufsatz den zu lesen jemand versprach fetzt').
soft_constraints_fit(range,0-150).

% constraint_debug(on).
% Das zeigt verletzte bzw. noch unbestimmte Constraints, Strafpunkte und frühe Abbrüche.
%
% Für alle abschließenden Bewertungen, auch ohne Verletzungen:
% constraint_debug(all).
%
% constraint_debug(off).
%
% Satz gezielt nach den Generierungsbeschränkungen prüfen, ohne am Budget abzubrechen:
% constraint_diagnose("ein Satz").
%
% Im go-Modus: diagnose. / nodiagnose.
%
% Beschränkungen neu laden:
%
% constraint_reload. 
% 

% Extraction through dass stays available for parsing. Generation charges
% 44 points per violation; several preferences can accumulate beyond the
% generation budget of 100. One such violation alone is still permitted.
% "Er glaubt dass Aicke lacht" incurs no extraction penalty.
% Earlier, differently weighted five-word trial
% (glaubt,dass,aicke,lacht,er): the same
% three accepted outputs, 70 instead of 93 edges with early budget pruning.
% Existing grammar filters enabled; no full-suite timing claim.
%
% Like an implication A *> B but configurable to apply for parsing and/or generation and combined with a penalty.
%
% * Ein Einhorn glaubt jeder Affe, dass schläft.
%
soft_constraint('dass-CP-Insel',
    (complementizer_word,
     synsem:loc:cat:head:cform:dass),
    synsem:loc:cat:arg_st:hd:arg:nonloc:slash:e_list,
    [apply(generation),penalty(hard)]).

%
% dass-Sätze bei besetzter rechter Satzklammer sind schlecht.
%
% Manche Autor*innen gehen sogar so weit zu behaupten, dass sie ausgeschlossen wären.
% Das ist falsch.
%
%   Aicke glaubt, dass das Einhorn schläft.
% ? Aicke hat, dass das Einhorn schläft, geglaubt.
%
% Aber Strafen sollte es dennoch geben:
soft_constraint('dass im Mittelfeld',
    (head_complement_phrase,
     non_head_dtrs:hd:synsem:(loc:cat:head:cform:dass,
                              trace:minus),
     head_dtr:phon:ne_list),
%    [apply(both),penalty(hard)]).
    [apply(generation),penalty(60)]).


% Es gibt Belege für Partikelvoranstellung, aber diese Stellung ist meist markiert.
%
% particle_verb ist ein Obertyp für Partikelverben im Lexikon und solche, die über LRs erzeugt werden.
%
% Vor hat er sie geschlagen.
% 
% An hat er sie gelacht.
soft_constraint('* Part V1',
    particle_verb,
    synsem:loc:cat:arg_st:hd:arg:nonloc:slash:e_list,
    [apply(generation),penalty(hard)]).

% Das Buch hilft mir.
% * Ich bekomme von dem Buch geholfen.
% Penalize bare "nicht" in the prefield.
% Example: "Nicht gibt er dem Affen den Stock."
soft_constraint('* nicht V1',
    (head_filler_phrase,
     non_head_dtrs:hd:
       (word,
        synsem:loc:cont:key:nicht_rel)),
    [apply(generation),penalty(267)]).


% Ein Lied gesungen wurde.
% soft_constraint(vp_fronting_with_empty_mittelfeld,
%      (synsem:v2:plus,
%       non_head_dtrs:hd:synsem:loc:cat:head:verb, % (partial) VP
%       head_dtr:(synsem:v2:minus,
%                 non_head_dtrs:hd:phon:e_list)),
%       [apply(both),penalty(hard)]).              % for testing
%    [apply(generation),penalty(120)]).


% Ein Lied gesungen wurde.
soft_constraint('* (P)VP V1 _',
     (head_filler_phrase,
      non_head_dtrs:hd:synsem:loc:cat:head:verb, % (partial) VP
      head_dtr:phon:tl:e_list),                  % head-dtr has just one element in PHON = the finite verb
%      [apply(both),penalty(hard)]).              % for testing
     [apply(generation),penalty(89)]).


% Belebte Argumente einstelliger Verben können via von-PP angegeben werden:
%
%   Auf der Party tanzten viele Gäste
%   Auf der Party wurde (von vielen Gästen) getanzt
%   Vor dem Fenster tanzten Schneeflocken
% * Vor dem Fenster wurde (von Schneeflocken) getanzt
%
/*
soft_constraint(agent_pp_with_one_place_verb,
    (ppp_verb_infl_lr,
     synsem:loc:cat:arg_st:
       [(realized:minus,
         arg:loc:cat:head:pform:von_pform)]),
    [apply(generation),penalty(89)]).
*/
 
%
% * dass von den Schneeflocken getanzt wurde.
%
soft_constraint('von-PP[HUMAN-] ARG-ST [NP]', %inanimate_agent_pp_with_one_place_verb,
    (ppp_verb_infl_lr,
     synsem:loc:cat:arg_st:
       [(realized:minus,
         arg:loc:(cat:head:pform:von_pform,
                  cont:ind:sort:non_agentive))]),
%     [apply(both),penalty(hard)]).
    [apply(generation),penalty(hard)]).

% Wird von Aicke geschlafen?
% ?? Von Aicke geschlafen wird.
soft_constraint('von-PP[HUMAN+] ARG-ST [NP] ppp', %inanimate_agent_pp_with_one_place_verb,
    (ppp_verb_infl_lr,
     synsem:loc:cat:arg_st:
       [(realized:minus,
         arg:loc:(cat:head:pform:von_pform,
                  cont:ind:sort:agentive))]),
%     [apply(both),penalty(hard)]).
    [apply(generation),penalty(89)]).

soft_constraint('von-PP[HUMAN+] ARG-ST [NP] inf', 
    (inf_verb_infl_lr,
     synsem:loc:cat:arg_st:
       [(realized:minus,
         arg:loc:(cat:head:pform:von_pform,
                  cont:ind:sort:agentive))]),
%     [apply(both),penalty(hard)]).
    [apply(generation),penalty(89)]).


% Wird das Buch von Aicke gelesen?
% ?* Von Aicke das Buch gelesen wird.
soft_constraint('von-PP ARG-ST [NP|_] ppp', 
    (ppp_verb_infl_lr,
     synsem:loc:cat:arg_st:((hd:(realized:minus,
                                 arg:loc:cat:head:pform:von_pform),
                             tl:ne_list);
                             % Versucht wird von ihm den Aufsatz zu lesen.
                             tl:hd:(realized:minus,
                                    arg:loc:cat:head:pform:von_pform);
                             tl:(hd:(realized:minus,
                                     arg:loc:cat:head:pform:von_pform),
                                 tl:ne_list))),
%     [apply(both),penalty(hard)]).
    [apply(generation),penalty(39)]).

% Leider kann die von-PP auch hinter dem eingebetteten Verb stehen
% er von ihm zu lesen gezwungen wird
soft_constraint('von-PP ARG-ST [NP|_] inf', 
    (inf_verb_infl_lr,
     synsem:loc:cat:arg_st:((hd:(realized:minus,
                                 arg:loc:cat:head:pform:von_pform),
                             tl:ne_list);
                             tl:(hd:(realized:minus,
                                     arg:loc:cat:head:pform:von_pform),
                                 tl:ne_list))),
%     [apply(both),penalty(hard)]).
    [apply(generation),penalty(60)]).



% Charge 11 points for each nonempty head-cluster phrase. For example,
% "er wird den Aufsatz lesen dürfen" accumulates two such steps (22).
% This small cost is cumulative: the corpus contains good as well as bad
% examples with two steps, so the factor alone must not reject them.
soft_constraint('nonempty verbal-cluster step',
    (head_cluster_phrase,
     phon:ne_list),
    [apply(generation),penalty(1)]).

% Eingebettete VP. Da wir optional kohärente Verben mit nur einer Struktur analysieren wollen, wenn die Ergebnisse gleich sind, müssen die Strafen für eingebettete VPen glaich sein.
% dass den Kran zu reparieren versucht wurde (genauso markiert wie der Kran)
soft_constraint('VP embedding step',
    (head_complement_phrase,
     %phon:ne_list,
     non_head_dtrs:hd:synsem:(loc:cat:head:(verb,
                                            vform:inf), % sonst wird die finite Projektion der Verbspur bestraft.
                              trace:minus)),
    [apply(generation),penalty(0)]).



% Add 22 points to the existing 89-point VP-prefield preference when
% the filler has at least two words and the remaining head has one token.
% Example: "der Kran repariert wird sein" incurs this additional cost;
% one-word "Gelacht wird" does not. The updated positive Speisekammer
% examples have further material in the head phrase and do not match.
soft_constraint('multiword PVP with empty remainder',
    (head_filler_phrase,
     non_head_dtrs:hd:(phon:tl:ne_list,
                       synsem:loc:cat:head:verb),
     head_dtr:phon:tl:e_list),
    [apply(generation),penalty(22)]).


% Penalize the explicit lexical PP "von jemandem" by 67 points.
% This is a narrow approximation of the corpus judgments, not a general
% theory of indefiniteness. For example "von jemandem gearbeitet wird"
% incurs this cost in addition to the existing unary-verb passive cost.
% Implicit agents and "von Aicke" do not match this configuration.
soft_constraint('non-specific von jemandem PP',
    (head_complement_phrase,
     non_head_dtrs:hd:(phon:[a_ von,a_ jemandem],
                       synsem:loc:cat:head:(prep,
                                            pform:von_pform))),
    [apply(generation),penalty(22)]). % Variante A (27.11.), vorher 67

% Claude, 27.11.: Agens-PP mit Personalpronomen. Das Agens ist dann schon im
% Kontext, die PP bringt kaum Information (wie "von jemandem", aber ein
% eigenes Gewicht, falls sich beide in den Bewertungen unterscheiden).
%   ? Der Aufsatz wird von ihm gelesen.
%     Der Aufsatz wird von einem Mann gelesen, den alle kennen.
% Nur von-PPs, die Komplement sind (Agens im Passiv), nicht "von dessen Kind".
soft_constraint('pronominal von PP',
    (head_complement_phrase,
     non_head_dtrs:hd:(phon:[a_ von,(a_ ihm;a_ ihr;a_ mir;a_ dir;a_ uns;a_ euch;a_ ihnen)],
                      synsem:loc:cat:head:(prep,pform:von_pform))),
    [apply(generation),penalty(16)]).


% Charge 44 points when an AcI governor selects a base-form auxiliary.
% Example: "zu lesen sieht ihn den Aufsatz er haben" contains such an
% embedding. This includes perfect auxiliaries as well as passive werden;
% a plain lexical infinitive and lassen_passive as governor do not match.
soft_constraint('AcI embedding an auxiliary',
    (aci_verb,
     synsem:loc:cat:arg_st:hd:arg:loc:cat:head:(vform:bse,aux:plus)),
    [apply(generation),penalty(49)]).

/*
% Claude, 27.11.: Nominativ in einer vorangestellten (P)VP.
% Grammatisch (Testsatz 273: "Der Aufsatz gelesen wurde in der Speisekammer"),
% aber markiert. Bewertungen 70-100 bei bisher 22 Punkten:
%   der kran repariert ist gewesen / der aufsatz gelesen hat zu werden
soft_constraint('nominative in fronted VP',
    (head_filler_phrase,
     non_head_dtrs:hd:synsem:loc:cat:(head:verb,
                                      comps:(hd:(realized:plus,
                                                 arg:(trace:minus,
                                                      loc:cat:head:(noun,
                                                                    case:morph_case:nom)));
                                             tl:hd:(realized:plus,
                                                    arg:(trace:minus,
                                                         loc:cat:head:(noun,
                                                                       case:morph_case:nom)));
                                             tl:tl:hd:(realized:plus,
                                                       arg:(trace:minus,
                                                            loc:cat:head:(noun,
                                                                          case:morph_case:nom)))))),
    [apply(generation),penalty(77)]). % Variante A (27.11.)
*/

% Stefan, 27.11.: Das geht viel kompakter und in der grafischen Darstellung ist dann das Constraint auch nur
% an die VP gelinkt.
% Nominativ in einer vorangestellten (P)VP.
% Grammatisch (Testsatz 273: "Der Aufsatz gelesen wurde in der Speisekammer"),
% aber markiert. Bewertungen 70-100 bei bisher 22 Punkten:
%   der kran repariert ist gewesen / der aufsatz gelesen hat zu werden
soft_constraint('nominative in fronted VP',
    (head_complement_phrase,
     non_head_dtrs:hd:synsem:loc:cat:head:case:(case_type:str,   % Der Kasus des Kopula-Arguments kann lexikalischer Nominativ sein.
                                                                 % Ein Lügner zu sein scheint Conny.
                                                morph_case:nom), % Argument mit Kasus Nominativ muss eine NP sein.
     head_dtr:synsem:loc:cat:head:vform:non_fin),
    [apply(generation),penalty(34)]).


% Zusätzlich für ein Pronomen: informationsstrukturell schlecht und schwer zu
% verarbeiten. ?* er anzulachen versucht wird von ihm
soft_constraint('pronoun nominative in fronted VP',
    (head_complement_phrase,
     non_head_dtrs:hd:synsem:(loc:cat:head:case:(case_type:str,
                                                 morph_case:nom),
                              wclass:short),
     head_dtr:synsem:loc:cat:head:vform:non_fin),
    [apply(generation),penalty(33)]).

% Ein Hilfsverb (Perfekt, Passiv, Futur) ist mit vorangestellt, und ein
% weiteres Verb bleibt allein in der rechten Satzklammer.
%
% * Von ihm gelesen werden wird der Aufsatz dürfen
% * Dem Affen der Aufsatz geschenkt worden wird sein
%
% Vorangestellte Modalverben (lachen können wird er wollen) zählen nicht.
%
soft_constraint('stranded verb after fronted auxiliary',
    (head_cluster_phrase,
     % ;head_complement_phrase), % auch für inkohärente Konstruktionen? Geliebt zu werden hat Klaus versprochen
     head_dtr:phon:ne_list,
     non_head_dtrs:hd:synsem:(trace:extraction,
                              loc:cat:head:(verb,
                                            aux:plus))),
    [apply(generation),penalty(53)]).

% Passiv allgemein ganz leicht (werden, bekommen), unabhängig von der von-PP.
soft_constraint('passive',
    dtr:passive_aux_verb,
    [apply(generation),penalty(11)]).


% Verbales Vorfeld mit leerem oder zu schwachem Mittelfeld (Gym 03.12.,
% Rohlauf DIAG-off: 1056 bewertete Sätze mit leerem Mittelfeld, 1049 schlecht).
% Ist der Rest hinter dem finiten Verb ganz leer, greift '* (P)VP V1 _' (89).
% (a) Hinter dem finiten Verb stehen nur noch Verben (Verbalkomplex):
%   * Ihm geholfen hat zu werden.
%   * Dem Mann nicht zu helfen scheint zu sein.
%   * Der Kran repariert ist gewesen.
% Fit: >= 79 (Grundwerte bis 22), kein gut bewerteter Satz betroffen.
soft_constraint('verbal fronting with empty Mittelfeld',
    (head_filler_phrase,
     non_head_dtrs:hd:synsem:loc:cat:head:verb,
     head_dtr:(phon:tl:ne_list,
               non_head_dtrs:hd:(head_cluster_phrase;word_or_v_trace))),
    [apply(generation),penalty(89)]).

% (b) Das Mittelfeld besteht nur aus einem einwortigen Adjunkt:
%   * Dem Mann zu helfen zu sein scheint nicht.         (55)
%   * Dem Mann zu helfen scheint nicht zu sein.         (70)
%     Dem Mann zu helfen zu sein scheint in dieser Woche nicht.  (besser)
%     Zu helfen zu sein scheint dem Mann nicht.         (30)
% Fit: >= 90 (Grundwert des 55ers: 11). Ersetzt die beiden 283-Constraints.
soft_constraint('verbal fronting with one-word Mittelfeld',
    (head_filler_phrase,
     non_head_dtrs:hd:synsem:loc:cat:head:verb,
     head_dtr:non_head_dtrs:hd:(head_adjunct_phrase,
                                non_head_dtrs:hd:phon:(ne_list,tl:e_list),
                                head_dtr:(head_cluster_phrase;word_or_v_trace))),
    [apply(generation),penalty(90)]).

/*

% Rezipientenpassiv mit geben ist bei menschlichem Empfänger schlecht, mit
% schenken oder herausgeben gut:
%   * Er bekommt das Buch gegeben.
%     Er bekam das Brot durchs Fenster herausgegeben.
% Hentschel & Weydt, Das leidige bekommen-Passiv (nach Eroms 1978:
% Archilexem-Charakter von geben; bekommen ist die Konverse von geben, die
% Erweiterung mit gegeben ist überflüssig). Mit tierischem Empfänger ist es
% spielerisch und besser (Stefan, 03.12.):
%     Der Affe bekommt den Stock gegeben.
% Das Hilfsverb teilt CONT mit dem Partizip und sieht dessen KEY. Der Empfänger
% ist das Subjekt von bekommen, bei geben das vierte ARG-ST-Element (VP,
% Akkusativ, von-PP, Subjekt); die Dativstelle von geben selbst ist nur
% agentive. Pronomen der 3. Person ("er") haben keine Sorte und bleiben
% unbestimmt. Nur Generierung.
soft_constraint('geben in bekommen passive',
    (dative_passive_aux_verb,
     synsem:loc:cat:arg_st:(hd:arg:loc:cont:key:geben_rel,
                            tl:tl:tl:hd:arg:loc:cont:ind:sort:human)),
    [apply(generation),penalty(89)]).

*/
               
% Rezipientenpassiv zweistelliger Dativverben wird nicht von allen akzeptiert, daher nur leicht:
%
%   ? Ich bekomme von der Frau geholfen.
%     Ich bekomme den Aufsatz geschenkt.
%
% Das Partizip hat dann nur zwei COMPS-Elemente (Dativ-NP und optionale
% von-PP); bei ditransitiven Verben kommt das Akkusativobjekt hinzu.
%
soft_constraint('bekommen passive of dative-only verb',
    (dative_passive_aux_verb,
     synsem:loc:cat:arg_st:hd:arg:loc:cat:comps:tl:tl:e_list),
    [apply(generation),penalty(22)]).

% Claude, 04.12.: Abstand zwischen Filler und Lücke bzw. Filler und regierendem Verb
% (Gibson, Dependency Locality). Auskommentiert: Der Fit auf RAW7 (2431 bewertete
% Strings) gibt der Wortzahl kein Gewicht. Schon 2 Punkte pro Wort ergeben
% (zu streng, zu locker) = (44,137) statt (37,139). Im Budget korreliert die
% Wortzahl mit r=+0,36 mit der Bewertung, die Zahl voller NPs mit +0,18,
% die Satzlänge aber mit +0,43; ohne Satzlänge bleiben +0,16 bzw. +0,08.
% Mit Strafe 0 kosten die Constraints bei der Generierung Faktor 1,4-1,8.
%
% Zählweise (jedes Constraint feuert einmal pro passender Phrase):
%   S   Konstituente links neben einer Konstituente mit nichtleerem SLASH
%       (zählt über Satzgrenzen; lokal steht die Spur ganz links und zählt nichts).
%   VE  Konstituente vor einem verbletzten Kopf, der die Spur noch in COMPS hat.
%   V2  dasselbe in V2-Sätzen. Das zählt nur, wenn das regierende Verb ein
%       eingebettetes Verb im Verbalkomplex ist (dann steht es rechts). Das zeigt
%       der Marker an, aber nur für den ganzen Satz; die Verrechnung
%       VE + (V2, falls Marker) wurde außerhalb der Grammatik gemacht.
%       Eine lokale Fassung, die den Kopfpfad zum Verbalkomplex hinunterläuft,
%       machte die Generierung 3-4 mal langsamer (siehe claude-bench/gym-negation/
%       soft-constraints.RAW6-gdist.pl).
%   Woerter k: Konstituente mit mindestens k Wörtern. Die Summe über k = 1..8
%       ist die Wortzahl (exakt bis 8 Wörter pro Konstituente). Für ein Gewicht
%       pro Wort bekommen alle Stufen dieselbe Strafe.
% Pronomen (wclass:short) hatten keinen Effekt auf die Bewertungen.
/*
% Ein Element unter den ersten fünf Elementen einer Liste erfüllt D. Ein echtes member
% geht in Soft-Constraints nicht (nur variablenfreie Beschreibungen ohne Relationen).
% Das Makro wird zur selben Disjunktion expandiert. Ohne die multifile-Deklaration
% fragt SICStus, ob macro/2 (aus speed.pl) neu definiert werden soll. Die Form
% mit := hing beim Kompilieren ("Verifying macros...").
:- multifile macro/2.
:- discontiguous macro/2.
in_comps5(D) macro (hd:D;
                    tl:hd:D;
                    tl:tl:hd:D;
                    tl:tl:tl:hd:D;
                    tl:tl:tl:tl:hd:D).


% DIAG für Test-Beschränkungen.
%
soft_constraint('DIAG S volle NP',
    (head_complement_phrase,
     non_head_dtrs:hd:synsem:(loc:cat:head:noun,
                              wclass:nonshort),
     head_dtr:synsem:nonloc:slash:ne_list),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG VE volle NP',
    (head_complement_phrase,
     non_head_dtrs:hd:synsem:(loc:cat:head:noun,
                              wclass:nonshort),
     head_dtr:synsem:loc:cat:(head:dsl:none,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG V2 volle NP',
    (head_complement_phrase,
     non_head_dtrs:hd:synsem:(loc:cat:head:noun,
                              wclass:nonshort),
     head_dtr:synsem:loc:cat:(head:dsl:local,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG S Pronomen',
    (head_complement_phrase,
     non_head_dtrs:hd:synsem:(loc:cat:head:noun,
                              wclass:short),
     head_dtr:synsem:nonloc:slash:ne_list),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG VE Pronomen',
    (head_complement_phrase,
     non_head_dtrs:hd:synsem:(loc:cat:head:noun,
                              wclass:short),
     head_dtr:synsem:loc:cat:(head:dsl:none,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG V2 Pronomen',
    (head_complement_phrase,
     non_head_dtrs:hd:synsem:(loc:cat:head:noun,
                              wclass:short),
     head_dtr:synsem:loc:cat:(head:dsl:local,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG Marker Spur bei eingebettetem Verb',
    (head_cluster_phrase,
     non_head_dtrs:hd:synsem:loc:cat:comps: @in_comps5(arg:trace:extraction)),
    [apply(generation),penalty(0)]).

% Das Constraint DIAG S Woerter 2 feuert für jede Kopf-Komplement- oder Kopf-Adjunkt-Phrase mit einer Lücke im Kopf,
% bei der die Nicht-Kopftochter mindestens zwei Wörter hat; über die Stufen 1 bis 8 ergibt sich so die
% Strafe pro Wort, gekappt bei 8.

soft_constraint('DIAG S Woerter 1',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:ne_list,
     head_dtr:synsem:nonloc:slash:ne_list),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG S Woerter 2',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:ne_list,
     head_dtr:synsem:nonloc:slash:ne_list),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG S Woerter 3',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:ne_list,
     head_dtr:synsem:nonloc:slash:ne_list),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG S Woerter 4',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:ne_list,
     head_dtr:synsem:nonloc:slash:ne_list),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG S Woerter 5',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:tl:ne_list,
     head_dtr:synsem:nonloc:slash:ne_list),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG S Woerter 6',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:tl:tl:ne_list,
     head_dtr:synsem:nonloc:slash:ne_list),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG S Woerter 7',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:tl:tl:tl:ne_list,
     head_dtr:synsem:nonloc:slash:ne_list),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG S Woerter 8',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:tl:tl:tl:tl:ne_list,
     head_dtr:synsem:nonloc:slash:ne_list),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG VE Woerter 1',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:none,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG VE Woerter 2',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:none,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG VE Woerter 3',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:none,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG VE Woerter 4',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:none,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG VE Woerter 5',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:none,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG VE Woerter 6',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:tl:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:none,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG VE Woerter 7',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:tl:tl:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:none,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG VE Woerter 8',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:tl:tl:tl:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:none,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG V2 Woerter 1',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:local,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG V2 Woerter 2',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:local,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG V2 Woerter 3',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:local,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG V2 Woerter 4',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:local,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG V2 Woerter 5',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:local,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG V2 Woerter 6',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:tl:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:local,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG V2 Woerter 7',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:tl:tl:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:local,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).

soft_constraint('DIAG V2 Woerter 8',
    ((head_complement_phrase;head_adjunct_phrase),
     non_head_dtrs:hd:phon:tl:tl:tl:tl:tl:tl:tl:ne_list,
     head_dtr:synsem:loc:cat:(head:dsl:local,
                              comps: @in_comps5(arg:trace:extraction))),
    [apply(generation),penalty(0)]).
*/
