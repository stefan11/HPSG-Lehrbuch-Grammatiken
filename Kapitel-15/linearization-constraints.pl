% -*- coding: utf-8; mode: trale-prolog -*-
% LP-Regeln für Kapitel 15. Die Domäne kommt aus DOMAIN (syntax.pl, lp-domain-local.pl).
% Übernommen sind die Regeln aus Kapitel 17, die nur Merkmale benutzen, die es
% in Kapitel 15 gibt (WCLASS aus weights.pl), mit den Werten aus Kapitel 17.
% Die Regeln zu "nicht" und "oft" benutzen CONT:KEY und CONT:DEFINITENESS
% (signature.tdl, le_macros.pl, syntax.pl). Regeln mit roles(...) fehlen.
% Die Budgets stehen in soft-constraints.pl.

:- dynamic lp_rule/2.
:- multifile lp_rule/2.
:- dynamic lp_rule/4.
:- multifile lp_rule/4.
:- discontiguous lp_rule/4.

% Beim Parsen: Ein Pronomen steht vor einem dass-Satz.
% * Glaubt, dass der Affe schläft, er?
lp_rule('Pronoun < dass-CP (parsing)',
        (loc:cat:head:noun,
         wclass:short),
        loc:cat:head:(comp,
                      cform:dass),
        [apply(parsing),penalty(hard)]).

% NP < dass-CP (generation)
lp_rule('NP < dass-CP (generation)',
        loc:cat:head:noun,
        loc:cat:head:(comp,
                      cform:dass),
        [apply(generation),penalty(hard)]).

% PP < dass-CP
lp_rule('PP < dass-CP',
        loc:cat:head:comp_prep, % nur Argument-PPs
        loc:cat:head:(comp,
                      cform:dass),
        [apply(generation),penalty(hard)]).

% Expletives es vor verbalen Projektionen. Andere NPen können vor es stehen:
% dass er es regnen sieht
% * dass zu regnen es beginnt
lp_rule('NP[expl] < VP',
        loc:(cat:head:noun,
             cont:ind:expl),
        loc:cat:head:verb,
        [apply(both),penalty(hard)]).

% Belebtes vor Unbelebtem (Sorten am Index, siehe signature.tdl).
% Die Belohnung kann eine andere LP-Strafe für dasselbe Paar ausgleichen.
lp_rule('belebt < unbelebt',
        loc:(cat:head:(noun;prep),
             cont:ind:sort:agentive),
        loc:(cat:head:(noun;prep),
             cont:ind:sort:non_agentive),
        [apply(both),penalty(15),reward(22)]).

% Wörter mit zwei oder drei Buchstaben stehen vor verbalen Phrasen.
lp_rule('short < VP',
        (loc:cat:head:noun,
         wclass:short),
        (phrase:plus,
         loc:cat:head:verb),
        [apply(generation),penalty(hard)]).

% Angelacht wird von ihm er.
lp_rule('pronoun < PP',
        (loc:cat:head:noun,
         wclass:short),
        loc:cat:head:comp_prep, % nur Argument-PPs
        [apply(generation),penalty(34)]). % zusätzlich zu 'NP < PP'

% NP < PP
lp_rule('NP < PP',
        loc:cat:head:noun,
        loc:cat:head:comp_prep, % nur Argument-PPs
        [apply(generation),penalty(33)]).

% Bei zwei Akkusativen steht der belebte vor dem unbelebten.
% er sieht den Aufsatz ihn lesen müssen
lp_rule('NP[acc,animate] < NP[acc,inanimate]',
        loc:(cat:head:(noun,
                       case:morph_case:acc),
             cont:ind:sort:agentive),
        loc:(cat:head:(noun,
                       case:morph_case:acc),
             cont:ind:sort:non_agentive),
        [apply(both),penalty(hard)]).

% ?* Den Aufsatz verspricht ihm zu lesen jemand.
lp_rule('NP < VP/XP (freezing)',
        loc:cat:head:noun,
        (phrase:plus,
         loc:cat:head:verb,
         nonloc:slash:ne_list),
        [apply(generation),penalty(90)]).

% den Aufsatz zu lesen von ihm versucht wird
lp_rule('PP < VP[inf]',
        loc:cat:head:comp_prep, % nur Argument-PPs
        loc:cat:head:(verb,
                      vform:inf),
        [apply(generation),penalty(25)]).

% Adverbiale PP (MOD synsem: mod_prep)
lp_rule('NP[nom] < adjunct PP',
        loc:cat:head:noun,
        loc:cat:head:mod_prep,
        [apply(generation),penalty(17)]).

% * Den Aufsatz beginnt zu lesen er.
lp_rule('pronoun < VP[inf]',
        (loc:cat:head:noun,
         wclass:short),
        loc:cat:head:vform:inf,
        [apply(generation),penalty(hard)]).

% Kurzes Nominativpronomen vor Objekten.
lp_rule('short nominative < gen/dat/acc',
        (loc:cat:head:(noun,
                       case:(case_type:str,
                             morph_case:nom)),
         wclass:short),
        loc:cat:head:(noun,
                      case:morph_case:gen_or_dat_or_acc),
        [apply(generation),penalty(86)]).

% Schwache oblique Pronomen vor vollen NPs (Wackernagel).
% ? zu helfen hat der Mann ihm
lp_rule('pronoun < NP[nom]',
        (loc:cat:head:(noun,
                       case:morph_case:gen_or_dat_or_acc),
         wclass:short),
        (loc:cat:head:(noun,
                       case:morph_case:nom),
         wclass:nonshort),
        [apply(generation),penalty(33)]).

lp_rule('pronoun < NP[obl]',
        (loc:cat:head:(noun,
                       case:morph_case:gen_or_dat_or_acc),
         wclass:short),
        (loc:cat:head:(noun,
                       case:morph_case:gen_or_dat_or_acc),
         wclass:nonshort),
        [apply(generation),penalty(66)]).

% Pronomen vor Satznegation. "nicht er" geht nur als Konstituentennegation.
% ?* oft gibt nicht er den stock dem affen
lp_rule('pronoun < nicht',
        (loc:cat:head:noun,
         wclass:short),
        loc:cont:key:nicht_rel,
        [apply(generation),penalty(101)]).

% Satznegation steht hinter definiten und gegebenen Argumenten.
% Eine definite NP nach "nicht" ergibt Konstituentennegation (Kontrastakzent,
% sondern-Fortsetzung). Pronomen bestraft schon 'pronoun < nicht'.
%   ?* er gibt nicht dem Affen den Stock oft
%      er gibt dem Affen den Stock nicht oft
lp_rule('definite NP < nicht',
        (loc:(cat:head:noun,
              cont:definiteness:definite),
         wclass:nonshort),
        loc:cont:key:nicht_rel,
        [apply(generation),penalty(101)]).

% Die Agens-von-PP verhält sich wie ein Subjekt.
%   ?* den Stock gegeben bekommt der Affe nicht von ihm oft
lp_rule('von-PP < nicht',
        loc:cat:head:(prep,pform:von_pform),
        loc:cont:key:nicht_rel,
        [apply(generation),penalty(35)]).

% Schwache Pronomen stehen vor Frequenzadverbien (Wackernagel).
%   ?* den Stock gibt dem Affen nicht oft er
lp_rule('pronoun < oft',
        (loc:cat:head:noun,
         wclass:short),
        loc:cont:key:frequency_rel,
        [apply(generation),penalty(44)]).
