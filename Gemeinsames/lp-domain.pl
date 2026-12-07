% -*- coding: utf-8; mode: trale-prolog -*-
% Linearisierungsdomäne DOMAIN.
%
% DOMAIN ist eine Liste von Domänenobjekten in Oberflächenreihenfolge. Welche
% Objekte das sind, legt lp_object/2 in der Kapiteldatei lp-domain-local.pl
% fest: ab Kapitel 11 SYNSEM, davor das Zeichen selbst. Es sind dieselben
% Objekte, die die Beschreibungen in den lp_rule/4-Deklarationen prüfen.
%
% Aufbau:
%   - Ein overtes lexikalisches Zeichen hat DOMAIN < Objekt >, eine Spur < >.
%   - In binären Kopfstrukturen legt syntax.pl die Reihenfolge fest (INITIAL,
%     PRE_MODIFIER, FLIP) und verwendet je nach Seite
%       domain:lp_dom_left(Nichtkopf,Kopftochter)   Nichtkopf vorn
%       domain:lp_dom_right(Kopftochter,Nichtkopf)  Nichtkopf hinten
%     Die Domäne der Mutter ist die Domäne der Kopftochter mit dem Objekt des
%     Nichtkopfs links bzw. rechts angefügt. Der Nichtkopf bringt nur sich
%     selbst mit, nicht seine eigene Domäne (Kompaktierung). Eine Spur als
%     Nichtkopf trägt nichts bei.
%   - Nicht kopfgesteuerte Phrasen (Koordination, Relativsatz) sind eine
%     Einheit (Kapiteldatei).
%
% Prüfung: Beim Anfügen wird das neue Objekt mit allen Objekten verglichen,
% die schon in der Domäne der Kopftochter stehen (einschließlich des Kopfes),
% aber nur, wenn der Kopf INITIAL minus hat (Verben, Verbspur, Adjektive).
% Kam es links dazu, steht es vor allen alten Objekten: lp_pair(Neu,Alt);
% rechts umgekehrt: lp_pair(Alt,Neu). So wird jedes Paar genau einmal
% geprüft, wenn das spätere der beiden Objekte dazukommt.

:- multifile '*>'/2.
:- discontiguous '*>'/2.
:- multifile if/2.
:- discontiguous if/2.
:- multifile fun/1.
:- discontiguous fun/1.

% Lexikalische Zeichen: Das when wartet, bis feststeht, ob PHON leer ist
% (bei Spuren nicht immer sofort bekannt). Overt: das eigene Domänenobjekt,
% Spur: leere Domäne. In Kapitel 8-10 enthält ein Wort damit sich selbst
% (zyklische Struktur).
lexical_sign *>
  (Sign,
   phon:P,
   domain:D)
  goal lp_dom_lexical(P,Sign,D).

lp_dom_lexical(P,Sign,D) if
  when(P=(e_list;ne_list),
       lp_dom_lexical_phon(P,Sign,D)).
lp_dom_lexical_phon([],_,[]) if true.
lp_dom_lexical_phon([_|_],Sign,[Object]) if
  lp_object(Sign,Object).

% Einstieg aus syntax.pl. Durch fun ist das dritte Argument der Wert von
% DOMAIN: domain:lp_dom_left(NHD,HD). Beide sind nur Eingänge zu lp_dom_add/4
% und unterscheiden sich in der Seite. Gewartet wird, bis feststeht, ob der
% Nichtkopf eine Spur ist.
fun lp_dom_left(+,+,-).
lp_dom_left(N,H,D) if
  when(N=phon:(e_list;ne_list),
       lp_dom_add(N,H,(a_ left),D)).

fun lp_dom_right(+,+,-).
lp_dom_right(H,N,D) if
  when(N=phon:(e_list;ne_list),
       lp_dom_add(N,H,(a_ right),D)).

% Spur: Die Mutter übernimmt die Domäne der Kopftochter unverändert.
lp_dom_add(phon:e_list,domain:D,_,D) if true.
% Overter Nichtkopf: anfügen, dann prüfen, sobald INITIAL des Kopfes bekannt ist.
lp_dom_add((N,phon:ne_list),(H,domain:HD),Side,D) if
  (lp_object(N,New),
   lp_object(H,HO),
   lp_dom_join(Side,New,HD,D),
   when(HO=loc:cat:head:initial:(plus;minus),
        lp_domain_check_initial(HO,Side,New,HD))).

lp_dom_join((a_ left),New,HD,[New|HD]) if true.
lp_dom_join((a_ right),New,HD,D) if append(HD,[New],D).

% Nomina und Präpositionen (INITIAL plus) prüfen nicht. COMPS des Kopfes ist
% der Kontext für LP-Regeln mit roles(...) (Kapitel 16/17).
lp_domain_check_initial(loc:cat:head:initial:plus,_,_,_) if true.
lp_domain_check_initial(loc:cat:(head:initial:minus,
                                 comps:Comps),Side,New,HD) if
  lp_domain_pairs(Side,New,HD,Comps).

% Das neue Objekt mit jedem alten Objekt vergleichen. Das when wartet, bis die
% Domäne der Kopftochter (bzw. ihr Rest) als leer oder nichtleer bekannt ist.
lp_domain_pairs(Side,New,HD,Comps) if
  when(HD=(e_list;ne_list),
       lp_domain_pairs_list(Side,New,HD,Comps)).
lp_domain_pairs_list(_,_,[],_) if true.
lp_domain_pairs_list((a_ left),New,[Old|Rest],Comps) if
  (lp_pair(New,Old,Comps),
   lp_domain_pairs((a_ left),New,Rest,Comps)).
lp_domain_pairs_list((a_ right),New,[Old|Rest],Comps) if
  (lp_pair(Old,New,Comps),
   lp_domain_pairs((a_ right),New,Rest,Comps)).

% lp_pair(Links,Rechts,Comps): Links steht vor Rechts. Alle Paare werden mit
% derselben Regelmenge verglichen; Regeln, die nur Argumente oder nur
% Adverbiale betreffen, sagen das selbst über HEAD:MOD. Comps (COMPS des
% Kopfes) brauchen nur Regeln mit roles(...).
lp_pair(L,R,Comps) if
  lp_rules(L,R,fail,Comps).
