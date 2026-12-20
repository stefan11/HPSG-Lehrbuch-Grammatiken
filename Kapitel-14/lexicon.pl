% -*- coding: utf-8; mode: trale-prolog -*-
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%   $RCSfile: lexicon.pl,v $
%%  $Revision: 1.7 $
%%      $Date: 2006/02/26 18:08:12 $
%%     Author: Stefan Mueller (Stefan.Mueller@cl.uni-bremen.de)
%%    Purpose: Eine kleine Spielzeuggrammatik für die Lehre
%%   Language: Trale
%      System: TRALE 2.7.5 (release ) under Sicstus 3.12.0
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

:- multifile '--->'/2.

das ---> @det(nom_or_acc,sg,neu,strong,def_q).

der ---> @det(nom,sg,mas,strong,def_q).

% wir gedenken der Frau
% wir helfen der Frau
der ---> @det(gen_or_dat,sg,fem,strong,def_q).


% dem Mann/Buch
dem --->  @det(dat,sg,mas_or_neu,strong,def_q).

% den Mann
den ---> @det(acc,sg,mas,strong,def_q).


des ---> @det(gen,sg,mas_or_neu,strong,def_q).

die ---> @det(nom_or_acc,sg,fem,strong,def_q).


die ---> @det(nom_or_acc,pl,strong,def_q).
den ---> @det(dat,       pl,strong,def_q).
der ---> @det(gen,       pl,strong,def_q).


ein   ---> @det(nom,       sg,mas,       weak,  exists_q).
ein   ---> @det(nom_or_acc,sg,neu,       weak,  exists_q).
eine  ---> @det(nom_or_acc,sg,fem,       strong,exists_q).
einen ---> @det(acc,       sg,mas,       strong,exists_q).
einem ---> @det(dat,       sg,mas_or_neu,strong,exists_q).

einer ---> @det(gen_or_dat,sg,fem,       strong,exists_q).
eines ---> @det(gen,       sg,mas_or_neu,strong,exists_q).


jede  ---> @det(nom_or_acc,sg,fem,       strong,every_q).
jedem ---> @det(dat,       sg,mas_or_neu,strong,every_q).
jeder ---> @det(gen_or_dat,sg,fem,       strong,every_q).
jeder ---> @det(nom,       sg,mas,       strong,every_q).
jedes ---> @det(nom_or_acc,sg,neu,       strong,every_q).


die    ---> @rel_pronoun(nom_or_acc,third,sg,fem).
der    ---> @rel_pronoun(gen_or_dat,third,sg,fem).

der    ---> @rel_pronoun(nom,third,sg,mas).

dessen ---> @rel_pronoun(gen,third,sg,mas_or_neu).
dem    ---> @rel_pronoun(dat,third,sg,mas_or_neu).

den    ---> @rel_pronoun(acc,third,sg,mas).

das    ---> @rel_pronoun(nom_or_acc,third,sg,neu).


dessen ---> @possessive_rel_pronoun(mas_or_neu,sg).
deren  ---> @possessive_rel_pronoun(fem,sg).


% Nomina neutr

buch    ---> @noun(nom_or_dat_or_acc,neu,sg,buch_rel,info_bearer).
buches  ---> @noun(gen,              neu,sg,buch_rel,info_bearer).
bücher  ---> @noun(nom_or_gen_or_acc,neu,pl,buch_rel,info_bearer).
büchern ---> @noun(dat,              neu,pl,buch_rel,info_bearer).

kind   ---> @noun(nom_or_dat_or_acc,neu,sg,kind_rel,human).
kindes ---> @noun(gen,              neu,sg,kind_rel,human).
kinder ---> @noun(nom_or_gen_or_acc,neu,pl,kind_rel,human).
kindern ---> @noun(dat,             neu,pl,kind_rel,human).


beispiel ---> @noun(nom_or_dat_or_acc,neu,sg,beispiel_rel,info_content).

bild   ---> @relational_noun(nom_or_dat_or_acc,neu,sg,bild_rel,info_bearer).


einhorn ---> @noun(nom_or_dat_or_acc,neu,sg,einhorn_rel,animal).
einhorns ---> @noun(gen,neu,sg,einhorn_rel,animal).

fahrrad  ---> @noun(nom_or_dat_or_acc,neu,sg,fahrrad_rel,vehicle).
fahrrads ---> @noun(gen,              neu,sg,fahrrad_rel,vehicle).

lied   ---> @noun(nom_or_dat_or_acc,neu,sg,lied_rel,info_content).
liedes ---> @noun(gen,              neu,sg,lied_rel,info_content).

märchen  ---> @noun(nom_or_dat_or_acc,neu,sg,märchen_rel,info_content).
märchens ---> @noun(gen,              neu,sg,märchen_rel,info_content).


% Achtung! Mädchen hat das Genus Neutrum, für Pronomenbindung
% ist allerdings feminin oder neutrum möglich.
% Das Mädchen ... Sie/es ...

mädchen  ---> @noun(nom_or_dat_or_acc,neu,  fem_or_neu,sg,mädchen_rel,human).
mädchens ---> @noun(gen,              neu,  fem_or_neu,sg,mädchen_rel,human).
mädchen  ---> @noun(case,             genus,fem_or_neu,pl,mädchen_rel,human).


% Nomina mask

affe   ---> @noun(nom,       mas,sg,affe_rel,animal).
affen  ---> @noun(gen_or_dat_or_acc,mas,sg,affe_rel,animal).
affen  ---> @noun(case,      mas,pl,affe_rel,animal).

aufsatz   ---> @noun(nom_or_dat_or_acc,mas,sg,aufsatz_rel,info_bearer).
aufsatzes ---> @noun(gen,              mas,sg,aufsatz_rel,info_bearer).
aufsätze  ---> @noun(nom_or_gen_or_acc,mas,pl,aufsatz_rel,info_bearer).
aufsätzen ---> @noun(dat,              mas,pl,aufsatz_rel,info_bearer).

ball   ---> @noun(nom_or_dat_or_acc,mas,sg,ball_rel,thing).
balls  ---> @noun(gen,              mas,sg,ball_rel,thing).
bälle  ---> @noun(nom_or_gen_or_acc,mas,pl,ball_rel,thing).
bällen ---> @noun(dat,              mas,pl,ball_rel,thing).

film   ---> @noun(nom_or_dat_or_acc,mas,sg,film_rel,info_bearer).
films  ---> @noun(gen,              mas,sg,film_rel,info_bearer).
filme  ---> @noun(nom_or_gen_or_acc,mas,pl,film_rel,info_bearer).
filmen ---> @noun(dat,              mas,pl,film_rel,info_bearer).

mann    ---> @noun(nom_or_dat_or_acc,mas,sg,mann_rel,human).
mannes  ---> @noun(gen,              mas,sg,mann_rel,human).
männer  ---> @noun(nom_or_gen_or_acc,mas,pl,mann_rel,human).
männern ---> @noun(dat,              mas,pl,mann_rel,human).

mitarbeiter  ---> @noun(nom_or_dat_or_acc,mas,sg,mitarbeiter_rel,human).
mitarbeiters ---> @noun(gen,              mas,sg,mitarbeiter_rel,human).
mitarbeiter  ---> @noun(nom_or_gen_or_acc,mas,pl,mitarbeiter_rel,human).
mitarbeitern ---> @noun(dat,              mas,pl,mitarbeiter_rel,human).

mörder  ---> @noun(nom_or_dat_or_acc,mas,sg,mörder_rel,human).
mörders ---> @noun(gen,              mas,sg,mörder_rel,human).
mörder  ---> @noun(nom_or_gen_or_acc,mas,pl,mörder_rel,human).
mördern ---> @noun(dat,              neu,pl,mörder_rel,human).

roman   ---> @noun(nom_or_dat_or_acc,mas,sg,roman_rel,info_bearer).
romans  ---> @noun(gen,              mas,sg,roman_rel,info_bearer).
romane  ---> @noun(nom_or_gen_or_acc,mas,pl,roman_rel,info_bearer).
romanen ---> @noun(dat,              mas,pl,roman_rel,info_bearer).


stock    ---> @noun(nom_or_dat_or_acc,mas,sg,stock_rel,thing).
stockes  ---> @noun(gen,              mas,sg,stock_rel,thing).
stöcker  ---> @noun(nom_or_gen_or_acc,mas,pl,stock_rel,thing).
stöckern ---> @noun(dat,              mas,pl,stock_rel,thing).

eis  ---> @noun(nom_or_dat_or_acc,neu,sg,eis_rel,substance).
eises ---> @noun(gen,              neu,sg,eis_rel,substance).



% Nomina fem

frau   ---> @noun(case,fem,sg,frau_rel,human).
frauen ---> @noun(case,fem,pl,frau_rel,human).

speisekammer  ---> @noun(case,fem,sg,speisekammer_rel,nongeo_location).
speisekammern ---> @noun(case,fem,pl,speisekammer_rel,nongeo_location).

tochter  ---> @relational_noun(case,             fem,sg,tochter_rel,human).
töchter  ---> @relational_noun(nom_or_gen_or_acc,fem,pl,tochter_rel,human).
töchtern ---> @relational_noun(dat,              fem,pl,tochter_rel,human).

wurst   ---> @noun(case,fem,sg,wurst_rel,food).
würste  ---> @noun(nom_or_gen_or_acc,fem,pl,wurst_rel,food).
würsten ---> @noun(dat,              fem,pl,wurst_rel,food).


% adjektivisch flektierte Nomina
% Die Flexionsinformation ist identisch mit der der Adjektive,
% außer daß das Genus nie neutrum ist, da Beamte immer mas
% oder fem sind.
%
% Auskommentierte Formen werden nicht gebraucht. Bei Adjektiven sind
% sie notwendig, da der Artikel wegfallen kann:
%
% Er rechnet mit frischer Milch.
%
% Für den Nominativ & Akkusativ braucht man die Formen aber, da in Kopulakonstruktionen
% der Artikel wegfallen kann zulässig ist.
% 
% Er ist Beamter.
% Er ließ ihn Beamten werden.


beamte ---> @adj_noun(nom_or_acc,fem,        sg,dtype, beamter_rel, human).
beamte ---> @adj_noun(nom,       mas,        sg,strong,beamter_rel,human).
beamte ---> @adj_noun(nom_or_acc,fem_or_mas, pl,weak,  beamter_rel, human).

beamten ---> @adj_noun(gen_or_dat,fem_or_mas,sg,strong,beamter_rel,human).
%beamten ---> @adj_noun(gen,       mas,       sg,weak,  beamter_rel).  % nicht gebraucht
beamten ---> @adj_noun(case,      fem_or_mas,pl,strong,beamter_rel,human).
beamten ---> @adj_noun(acc,       mas,       sg,dtype, beamter_rel, human).
beamten ---> @adj_noun(gen,       mas,       pl,weak,  beamter_rel, human).
beamten ---> @adj_noun(dat,       fem_or_mas,pl,weak,  beamter_rel, human).

%beamtem ---> @adj_noun(dat,       mas,       sg,weak,  beamter_rel).  % nicht gebraucht


%
%beamter ---> @noun(gen_or_dat,fem,       sg,weak,  beamter_rel).      % nicht gebraucht

beamter ---> @adj_noun(nom,       mas,       sg,weak,  beamter_rel, human).
beamter ---> @adj_noun(gen,       fem_or_mas,pl,weak,  beamter_rel, human).




% Personalpronomina

ich    ---> @pers_pronoun(nom,first,sg).
meiner ---> @pers_pronoun(gen,first,sg).
mir    ---> @pers_pronoun(dat,first,sg).
mich   ---> @pers_pronoun(acc,first,sg).


du     ---> @pers_pronoun(nom,second,sg).
deiner ---> @pers_pronoun(gen,second,sg).
dir    ---> @pers_pronoun(dat,second,sg).
dich   ---> @pers_pronoun(acc,second,sg).


er     ---> @pers_pronoun(nom,third,sg,mas).
seiner ---> @pers_pronoun(gen,third,sg,mas_or_neu).
ihm    ---> @pers_pronoun(dat,third,sg,mas_or_neu).
ihn    ---> @pers_pronoun(acc,third,sg,mas).

sie   ---> @pers_pronoun(nom_or_acc,third,sg,fem).
ihrer ---> @pers_pronoun(gen,       third,sg,fem).
ihr   ---> @pers_pronoun(dat,       third,sg,fem).

es    ---> @pers_pronoun(nom_or_acc,third,sg,neu).


wir     ---> @pers_pronoun(nom,       first,pl).
unserer ---> @pers_pronoun(gen,       first,pl).
uns     ---> @pers_pronoun(dat_or_acc,first,pl).


ihr   ---> @pers_pronoun(nom,       second,pl).
eurer ---> @pers_pronoun(gen,       second,pl).
euch  ---> @pers_pronoun(dat_or_acc,second,pl).


sie   ---> @pers_pronoun(nom_or_acc,third,pl).
ihrer ---> @pers_pronoun(gen,       third,pl).
ihnen ---> @pers_pronoun(dat,       third,pl).


% Possessivpronomina

% Syntaktische Eigenschaften erst, dann semantische sein = mas, ihr = fem

mein   ---> @possessive(nom,       first, sg,genus,     sg,mas,       weak).
mein   ---> @possessive(nom_or_acc,first, sg,genus,     sg,neu,       weak).
meine  ---> @possessive(nom_or_acc,first, sg,genus,     sg,fem,       strong).
meine  ---> @possessive(nom_or_acc,first, sg,genus,     pl,genus,     strong).

meinen ---> @possessive(acc,       first, sg,genus,     sg,mas,       strong).
meinen ---> @possessive(dat,       first, sg,genus,     pl,genus,     strong).

meinem ---> @possessive(dat,       first, sg,genus,     sg,mas_or_neu,strong).

meiner ---> @possessive(gen_or_dat,first, sg,genus,     sg,fem,       strong).
meiner ---> @possessive(gen,       first, sg,genus,     pl,genus,     strong).

meines ---> @possessive(gen,       first, sg,genus,     sg,mas_or_neu,strong).

dein   ---> @possessive(nom,       second,sg,genus,     sg,mas,       weak).
dein   ---> @possessive(nom_or_acc,second,sg,genus,     sg,neu,       weak).
deine  ---> @possessive(nom_or_acc,second,sg,genus,     sg,fem,       strong).
deine  ---> @possessive(nom_or_acc,second,sg,genus,     pl,genus,     strong).

deinen ---> @possessive(acc,       second,sg,genus,     sg,mas,       strong).
deinen ---> @possessive(dat,       second,sg,genus,     pl,genus,     strong).

deinem ---> @possessive(dat,       second,sg,genus,     sg,mas_or_neu,strong).

deiner ---> @possessive(gen_or_dat,second,sg,genus,     sg,fem,       strong).
deiner ---> @possessive(gen,       second,sg,genus,     pl,genus,     strong).

deines ---> @possessive(gen,       second, sg,genus,    sg,mas_or_neu,strong).

ihr   ---> @possessive(nom,       third, sg,fem,sg,mas,       weak).
ihr   ---> @possessive(nom_or_acc,third, sg,fem,sg,neu,       weak).
ihre  ---> @possessive(nom_or_acc,third, sg,fem,sg,fem,       strong).
ihre  ---> @possessive(nom_or_acc,third, sg,fem,pl,genus,     strong).

ihren ---> @possessive(acc,       third, sg,fem,sg,mas,       strong).
ihren ---> @possessive(dat,       third, sg,fem,pl,genus,     strong).

ihrem ---> @possessive(dat,       third, sg,fem,sg,mas_or_neu,strong).

ihrer ---> @possessive(gen_or_dat,third, sg,fem,sg,fem,       strong).
ihrer ---> @possessive(gen,       third, sg,fem,pl,genus,     strong).

ihres ---> @possessive(gen,       third, sg,fem,sg,mas_or_neu,strong).

sein   ---> @possessive(nom,       third, sg,mas_or_neu,sg,mas,       weak).
sein   ---> @possessive(nom_or_acc,third, sg,mas_or_neu,sg,neu,       weak).
seine  ---> @possessive(nom_or_acc,third, sg,mas_or_neu,sg,fem,       strong).
seine  ---> @possessive(nom_or_acc,third, sg,mas_or_neu,pl,genus,     strong).

seinen ---> @possessive(acc,       third, sg,mas_or_neu,sg,mas,       strong).
seinen ---> @possessive(dat,       third, sg,mas_or_neu,pl,genus,     strong).

seinem ---> @possessive(dat,       third, sg,mas_or_neu,sg,mas_or_neu,strong).

seiner ---> @possessive(gen_or_dat,third, sg,mas_or_neu,sg,fem,       strong).
seiner ---> @possessive(gen,       third, sg,mas_or_neu,pl,genus,     strong).

seines ---> @possessive(gen,       third, sg,mas_or_neu,sg,mas_or_neu,strong).



aicke ---> @proper_noun(fem_or_mas,(a_ 'Aicke'),human).

conny ---> @proper_noun(fem_or_mas,(a_ 'Conny'),human).

% Verben

belle    ---> @np_verb(first, sg, bellen_rel, agentive).
bellst   ---> @np_verb(second,sg, bellen_rel, agentive).
bellt    ---> @np_verb(third, sg, bellen_rel, agentive).

bellen   ---> @np_verb(first_or_third, pl, bellen_rel, agentive).
bellt    ---> @np_verb(second,         pl, bellen_rel, agentive).

bellen   ---> @np_verb(bse, bellen_rel, agentive).

lache    ---> @np_verb(first, sg, lachen_rel, agentive).
lachst   ---> @np_verb(second,sg, lachen_rel, agentive).
lacht    ---> @np_verb(third, sg, lachen_rel, agentive).

lachen   ---> @np_verb(first_or_third, pl, lachen_rel, agentive).
lacht    ---> @np_verb(second,         pl, lachen_rel, agentive).

lachen   ---> @np_verb(bse, lachen_rel, agentive).

schlafe  ---> @np_verb(first, sg, schlafen_rel, agentive).
schläfst ---> @np_verb(second,sg, schlafen_rel, agentive).
schläft  ---> @np_verb(third, sg, schlafen_rel, agentive).

schmilzt  ---> @np_verb(third, sg, schmelzen_rel, thing_or_substance).

schlafen ---> @np_verb(first_or_third, pl, schlafen_rel, agentive).
schlaft  ---> @np_verb(second,         pl, schlafen_rel, agentive).

schlafen ---> @np_verb(bse, schlafen_rel, agentive).

spiele  ---> @np_verb(first,  sg, spielen_rel, agentive).
spielst ---> @np_verb(second, sg, spielen_rel, agentive).
spielt  ---> @np_verb(third,  sg, spielen_rel, agentive).

spielen ---> @np_verb(first_or_third, pl, spielen_rel, agentive).
spielt  ---> @np_verb(second,         pl, spielen_rel, agentive).

spielen ---> @np_verb(bse, spielen_rel, agentive).

graut    ---> @subjlos_np_verb(fin,dat,grauen_rel,human).
grauen   ---> @subjlos_np_verb(bse,dat,grauen_rel,human).

helfe    ---> @np_np_dat_verb(first, sg, helfen_rel, object, agentive).
hilfst   ---> @np_np_dat_verb(second,sg, helfen_rel, object, agentive).
hilft    ---> @np_np_dat_verb(third, sg, helfen_rel, object, agentive).

helfen   ---> @np_np_dat_verb(first_or_third, pl, helfen_rel, object, agentive).
helft    ---> @np_np_dat_verb(second,         pl, helfen_rel, object, agentive).

helfen   ---> @np_np_dat_verb(bse, helfen_rel, object, agentive).

jage     ---> @np_np_verb(first, sg, jagen_rel, agentive, agentive).
jagst    ---> @np_np_verb(second,sg, jagen_rel, agentive, agentive).
jagt     ---> @np_np_verb(third, sg, jagen_rel, agentive, agentive).

jagen    ---> @np_np_verb(first_or_third, pl, jagen_rel, agentive, agentive).
jaget    ---> @np_np_verb(second,         pl, jagen_rel, agentive, agentive).

jagen    ---> @np_np_verb(bse, jagen_rel, agentive, agentive).


kenne    ---> @np_np_verb(first, sg, kennen_rel, agentive, anything).
kennst   ---> @np_np_verb(second,sg, kennen_rel, agentive, anything).
kennt    ---> @np_np_verb(third, sg, kennen_rel, agentive, anything).

kennen   ---> @np_np_verb(first_or_third, pl, kennen_rel, agentive, anything).
kennt    ---> @np_np_verb(second,         pl, kennen_rel, agentive, anything).

kennen   ---> @np_np_verb(bse, kennen_rel, agentive, anything).

male     ---> @np_np_verb(first, sg, malen_rel, agentive, anything).
malst    ---> @np_np_verb(second,sg, malen_rel, agentive, anything).
malt     ---> @np_np_verb(third, sg, malen_rel, agentive, anything).

malen    ---> @np_np_verb(first_or_third, pl, malen_rel, agentive, anything).
malt     ---> @np_np_verb(second,         pl, malen_rel, agentive, anything).

malen    ---> @np_np_verb(bse, malen_rel, agentive, anything).

lese     ---> @np_np_verb(first, sg, lesen_rel, agentive, info_bearer).
liest    ---> @np_np_verb(second,sg, lesen_rel, agentive, info_bearer).
liest    ---> @np_np_verb(third, sg, lesen_rel, agentive, info_bearer).

lesen    ---> @np_np_verb(first_or_third, pl, lesen_rel, agentive, info_bearer).
lest     ---> @np_np_verb(second,         pl, lesen_rel, agentive, info_bearer).

lesen    ---> @np_np_verb(bse, lesen_rel, agentive, info_bearer).


liebe    ---> @np_np_verb(first, sg, lieben_rel, agentive, anything).
liebst   ---> @np_np_verb(second,sg, lieben_rel, agentive, anything).
liebt    ---> @np_np_verb(third, sg, lieben_rel, agentive, anything).

lieben   ---> @np_np_verb(first_or_third, pl, lieben_rel, agentive, anything).
liebt    ---> @np_np_verb(second,         pl, lieben_rel, agentive, anything).

lieben   ---> @np_np_verb(bse, lieben_rel, agentive, anything).


nehme  ---> @np_np_verb(first, sg, nehmen_rel, agentive, object).
nimmst ---> @np_np_verb(second,sg, nehmen_rel, agentive, object).
nimmt  ---> @np_np_verb(third, sg, nehmen_rel, agentive, object).

nehmen ---> @np_np_verb(first_or_third, pl, nehmen_rel, agentive, object).
nehmt  ---> @np_np_verb(second,         pl, nehmen_rel, agentive, object).

nehmen ---> @np_np_verb(bse, nehmen_rel, agentive, object).

singe  ---> @np_np_verb(first, sg, singen_rel, agentive, info_content).
singst ---> @np_np_verb(second,sg, singen_rel, agentive, info_content).
singt  ---> @np_np_verb(third, sg, singen_rel, agentive, info_content).

singen ---> @np_np_verb(first_or_third, pl, singen_rel, agentive, info_content).
singt  ---> @np_np_verb(second,         pl, singen_rel, agentive, info_content).

singen ---> @np_np_verb(bse, singen_rel, agentive, info_content).


gebe  ---> @np_np_np_verb(first, sg, geben_rel, agentive, agentive, object).
gibst ---> @np_np_np_verb(second,sg, geben_rel, agentive, agentive, object).
gibt  ---> @np_np_np_verb(third, sg, geben_rel, agentive, agentive, object).

geben ---> @np_np_np_verb(first_or_third, pl, geben_rel, agentive, agentive, object).
gebt  ---> @np_np_np_verb(second,         pl, geben_rel, agentive, agentive, object).

gab   ---> @np_np_np_verb(first_or_third, sg, geben_rel, agentive, agentive, object).

geben ---> @np_np_np_verb(bse, geben_rel, agentive, agentive, object).


erzähle  ---> @np_np_np_verb(first, sg, erzählen_rel, agentive, agentive, info_content).
erzählst ---> @np_np_np_verb(second,sg, erzählen_rel, agentive, agentive, info_content).
erzählt  ---> @np_np_np_verb(third, sg, erzählen_rel, agentive, agentive, info_content).

erzählen ---> @np_np_np_verb(first_or_third, pl, erzählen_rel, agentive, agentive, info_content).
erzählt  ---> @np_np_np_verb(second,         pl, erzählen_rel, agentive, agentive, info_content).

erzählte ---> @np_np_np_verb(first_or_third, sg, erzählen_rel, agentive, agentive, info_content).

erzählen ---> @np_np_np_verb(bse,erzählen_rel,agentive,agentive,info_content).



denke  ---> @np_pp_verb(first, sg, an_pform,acc,denken_an_rel,agentive,anything).
denkst ---> @np_pp_verb(second,sg, an_pform,acc,denken_an_rel,agentive,anything).
denkt  ---> @np_pp_verb(third, sg, an_pform,acc,denken_an_rel,agentive,anything).

denken ---> @np_pp_verb(first_or_third, pl, an_pform,acc,denken_an_rel,agentive,anything).
denkt  ---> @np_pp_verb(second,         pl, an_pform,acc,denken_an_rel,agentive,anything).

denken ---> @np_pp_verb(bse, an_pform,acc,denken_an_rel,agentive,anything).


% NP-/Satzargument mit unterspezifiziertem Linking.
fetze ---> @np_or_cp_verb(first,sg,fetzen_rel).
fetzt ---> @np_or_cp_verb(second_or_third,sg,fetzen_rel).

glaube  ---> @glauben_denken_verb(first, sg,glauben_rel,agentive).
glaubst ---> @glauben_denken_verb(second,sg,glauben_rel,agentive).
glaubt  ---> @glauben_denken_verb(third,sg,glauben_rel,agentive).

glauben ---> @glauben_denken_verb(first_or_third,pl,glauben_rel,agentive).
glaubt  ---> @glauben_denken_verb(second,        pl,glauben_rel,agentive).

glauben ---> @glauben_denken_verb(bse,glauben_rel,agentive).

freut   ---> @cp_np_verb(fin,freuen_rel).


% Modalverben

darf   ---> @modal_verb(first_or_third,sg,dürfen_rel).
darfst ---> @modal_verb(second,        sg,dürfen_rel).

dürfen ---> @modal_verb(first_or_third,pl,dürfen_rel).
dürft  ---> @modal_verb(second,        pl,dürfen_rel).

dürfen ---> @modal_verb(bse,dürfen_rel).

kann   ---> @modal_verb(first_or_third,sg,können_rel).
kannst ---> @modal_verb(second,        sg,können_rel).

können ---> @modal_verb(first_or_third,pl,können_rel).
könnt  ---> @modal_verb(second,        pl,können_rel).

können ---> @modal_verb(bse,können_rel).

muss    ---> @modal_verb(first_or_third,sg,müssen_rel).
musst   ---> @modal_verb(second,        sg,müssen_rel).

müssen ---> @modal_verb(first_or_third,pl,müssen_rel).
müsst  ---> @modal_verb(second,        pl,müssen_rel).

müssen ---> @modal_verb(bse,müssen_rel).


will   ---> @modal_verb(first_or_third,sg,wollen_rel).
willst ---> @modal_verb(second,        sg,wollen_rel).

wollen ---> @modal_verb(first_or_third,pl,wollen_rel).
wollt  ---> @modal_verb(second,        pl,wollen_rel).

wollen ---> @modal_verb(bse,wollen_rel).


% Hilfsverben

werde ---> @futur_aux_verb(first,  sg).
wirst ---> @futur_aux_verb(second, sg).
wird  ---> @futur_aux_verb(third,  sg).

werden ---> @futur_aux_verb(first_or_third, pl).
werdet ---> @futur_aux_verb(second,         pl).

habe  ---> @prefect_aux_verb(first, sg).
hast  ---> @prefect_aux_verb(second,sg).
hat   ---> @prefect_aux_verb(third, sg).
haben ---> @prefect_aux_verb(first_or_third, pl).
habt  ---> @prefect_aux_verb(second        , pl).

haben ---> @perfect_aux_verb(bse).


an  ---> @comp_prep(an_pform,acc).
von ---> @comp_prep(von_pform,dat).


in ---> @location_noun_mod_prep(in_rel).
in ---> @location_verb_mod_prep(in_rel).




interessante ---> @attr_adj(nom_or_acc,fem,sg,dtype, interessant_rel).
interessante ---> @attr_adj(nom,       mas,sg,strong,interessant_rel).
interessante ---> @attr_adj(nom_or_acc,neu,sg,strong,interessant_rel).
interessante ---> @attr_adj(nom_or_acc,    pl,weak,  interessant_rel).

interessanten ---> @attr_adj(gen_or_dat,genus,     sg,strong,interessant_rel).
interessanten ---> @attr_adj(case,      genus,     pl,strong,interessant_rel).
interessanten ---> @attr_adj(acc,       mas,       sg,dtype, interessant_rel).
interessanten ---> @attr_adj(gen,       mas,       sg,weak,  interessant_rel).
interessanten ---> @attr_adj(dat,       genus,     pl,weak,  interessant_rel).

interessantem ---> @attr_adj(dat,       mas_or_neu,sg,weak,  interessant_rel).

interessanter ---> @attr_adj(nom,       mas,       sg,weak,  interessant_rel).
interessanter ---> @attr_adj(gen_or_dat,fem,       sg,weak,  interessant_rel).
interessanter ---> @attr_adj(gen,       genus,     pl,weak,  interessant_rel).

interessantes ---> @attr_adj(nom_or_acc,neu,       sg,weak,  interessant_rel).


kluge ---> @attr_adj(nom_or_acc,fem,sg,dtype, klug_rel).
kluge ---> @attr_adj(nom,       mas,sg,strong,klug_rel).
kluge ---> @attr_adj(nom_or_acc,neu,sg,strong,klug_rel).
kluge ---> @attr_adj(nom_or_acc,    pl,weak,  klug_rel).

klugen ---> @attr_adj(gen_or_dat,genus,     sg,strong,klug_rel).
klugen ---> @attr_adj(case,      genus,     pl,strong,klug_rel).
klugen ---> @attr_adj(acc,       mas,       sg,dtype, klug_rel).
klugen ---> @attr_adj(gen,       mas_or_neu,sg,weak,  klug_rel).
klugen ---> @attr_adj(dat,       genus,     pl,weak,  klug_rel).

klugem ---> @attr_adj(dat,       mas_or_neu,sg,weak,  klug_rel).

kluger ---> @attr_adj(nom,       mas,       sg,weak,  klug_rel).
kluger ---> @attr_adj(gen_or_dat,fem,       sg,weak,  klug_rel).
kluger ---> @attr_adj(gen,       genus,     pl,weak,  klug_rel).


kluges ---> @attr_adj(nom_or_acc,neu,       sg,weak,  klug_rel).

kleine ---> @attr_adj(nom_or_acc,fem,sg,dtype, klein_rel).
kleine ---> @attr_adj(nom,       mas,sg,strong,klein_rel).
kleine ---> @attr_adj(nom_or_acc,neu,sg,strong,klein_rel).
kleine ---> @attr_adj(nom_or_acc,    pl,weak,  klein_rel).

kleinen ---> @attr_adj(gen_or_dat,genus,     sg,strong,klein_rel).
kleinen ---> @attr_adj(case,      genus,     pl,strong,klein_rel).
kleinen ---> @attr_adj(acc,       mas,       sg,dtype, klein_rel).
kleinen ---> @attr_adj(gen,       mas_or_neu,sg,weak,  klein_rel).
kleinen ---> @attr_adj(dat,       genus,     pl,weak,  klein_rel).

kleinem ---> @attr_adj(dat,       mas_or_neu,sg,weak,  klein_rel).

kleiner ---> @attr_adj(nom,       mas,       sg,weak,  klein_rel).
kleiner ---> @attr_adj(gen_or_dat,fem,       sg,weak,  klein_rel).
kleiner ---> @attr_adj(gen,       genus,     pl,weak,  klein_rel).

kleines ---> @attr_adj(nom_or_acc,neu,       sg,weak,  klein_rel).


schöne ---> @attr_adj(nom_or_acc,fem,sg,dtype, schön_rel).
schöne ---> @attr_adj(nom,       mas,sg,strong,schön_rel).
schöne ---> @attr_adj(nom_or_acc,neu,sg,strong,schön_rel).
schöne ---> @attr_adj(nom_or_acc,    pl,weak,  schön_rel).

schönen ---> @attr_adj(gen_or_dat,genus,     sg,strong,schön_rel).
schönen ---> @attr_adj(case,      genus,     pl,strong,schön_rel).
schönen ---> @attr_adj(acc,       mas,       sg,dtype, schön_rel).
schönen ---> @attr_adj(gen,       mas_or_neu,sg,weak,  schön_rel).
schönen ---> @attr_adj(dat,       genus,     pl,weak,  schön_rel).

schönem ---> @attr_adj(dat,       mas_or_neu,sg,weak,  schön_rel).

schöner ---> @attr_adj(nom,       mas,       sg,weak,  schön_rel).
schöner ---> @attr_adj(gen_or_dat,fem,       sg,weak,  schön_rel).
schöner ---> @attr_adj(gen,       genus,     pl,weak,  schön_rel).

schönes ---> @attr_adj(nom_or_acc,neu,       sg,weak,  schön_rel).


schwierige ---> @attr_adj(nom_or_acc,fem,sg,dtype, schwierig_rel).
schwierige ---> @attr_adj(nom,       mas,sg,strong,schwierig_rel).
schwierige ---> @attr_adj(nom_or_acc,neu,sg,strong,schwierig_rel).
schwierige ---> @attr_adj(nom_or_acc,    pl,weak,  schwierig_rel).

schwierigen ---> @attr_adj(gen_or_dat,genus,     sg,strong,schwierig_rel).
schwierigen ---> @attr_adj(case,      genus,     pl,strong,schwierig_rel).
schwierigen ---> @attr_adj(acc,       mas,       sg,dtype, schwierig_rel).
schwierigen ---> @attr_adj(gen,       mas_or_neu,sg,weak,  schwierig_rel).
schwierigen ---> @attr_adj(dat,       genus,     pl,weak,  schwierig_rel).

schwierigem ---> @attr_adj(dat,       mas_or_neu,sg,weak,  schwierig_rel).

schwieriger ---> @attr_adj(nom,       mas,       sg,weak,  schwierig_rel).
schwieriger ---> @attr_adj(gen_or_dat,fem,       sg,weak,  schwierig_rel).
schwieriger ---> @attr_adj(gen,       genus,     pl,weak,  schwierig_rel).

schwieriges ---> @attr_adj(nom_or_acc,neu,       sg,weak,  schwierig_rel).


treue ---> @attr_adj_np(nom_or_acc,fem,sg,dtype, treu_rel,dat).
treue ---> @attr_adj_np(nom,       mas,sg,strong,treu_rel,dat).
treue ---> @attr_adj_np(nom_or_acc,neu,sg,strong,treu_rel,dat).
treue ---> @attr_adj_np(nom_or_acc,    pl,weak,  treu_rel,dat).

treuen ---> @attr_adj_np(gen_or_dat,genus,     sg,strong,treu_rel,dat).
treuen ---> @attr_adj_np(case,      genus,     pl,strong,treu_rel,dat).
treuen ---> @attr_adj_np(acc,       mas,       sg,dtype, treu_rel,dat).
treuen ---> @attr_adj_np(gen,       mas_or_neu,sg,weak,  treu_rel,dat).
treuen ---> @attr_adj_np(dat,       genus,     pl,weak,  treu_rel,dat).

treuem ---> @attr_adj_np(dat,       mas_or_neu,sg,weak,  treu_rel,dat).

treuer ---> @attr_adj_np(nom,       mas,       sg,weak,  treu_rel,dat).
treuer ---> @attr_adj_np(gen_or_dat,fem,       sg,weak,  treu_rel,dat).
treuer ---> @attr_adj_np(gen,       genus,     pl,weak,  treu_rel,dat).


treues ---> @attr_adj_np(nom_or_acc,neu,       sg,weak,  treu_rel,dat).


mutmaßliche ---> @scopal_attr_adj(nom_or_acc,fem,sg,dtype, mutmaßlich_rel).
mutmaßliche ---> @scopal_attr_adj(nom,       mas,sg,strong,mutmaßlich_rel).
mutmaßliche ---> @scopal_attr_adj(nom_or_acc,neu,sg,strong,mutmaßlich_rel).
mutmaßliche ---> @scopal_attr_adj(nom_or_acc,    pl,weak,  mutmaßlich_rel).

mutmaßlichen ---> @scopal_attr_adj(gen_or_dat,genus,     sg,strong,mutmaßlich_rel).
mutmaßlichen ---> @scopal_attr_adj(case,      genus,     pl,strong,mutmaßlich_rel).
mutmaßlichen ---> @scopal_attr_adj(acc,       mas,       sg,dtype, mutmaßlich_rel).
mutmaßlichen ---> @scopal_attr_adj(gen,       mas_or_neu,sg,weak,  mutmaßlich_rel).
mutmaßlichen ---> @scopal_attr_adj(dat,       genus,     pl,weak,  mutmaßlich_rel).

mutmaßlichem ---> @scopal_attr_adj(dat,       mas_or_neu,sg,weak,  mutmaßlich_rel).

mutmaßlicher ---> @scopal_attr_adj(nom,       mas,       sg,weak,  mutmaßlich_rel).
mutmaßlicher ---> @scopal_attr_adj(gen_or_dat,fem,       sg,weak,  mutmaßlich_rel).
mutmaßlicher ---> @scopal_attr_adj(gen,       genus,     pl,weak,  mutmaßlich_rel).


mutmaßliches ---> @scopal_attr_adj(nom_or_acc,neu,       sg,weak,  mutmaßlich_rel).




angeblich ---> @scopal_adv(angeblich_rel).

nicht ---> @scopal_adv(nicht_rel).

wahrscheinlich ---> @scopal_adv(wahrscheinlich_rel).

morgen ---> @isect_adv(morgen_rel).

oft ---> @isect_adv(oft_rel).


dass ---> @complementizer(dass).


% Die zyklische Verbspur. Im Prinzip bräuchte man nicht mal die Information darüber, dass es ein Verb und final ist.
empty
   (trace,
    synsem:(loc:(Loc,
                 cat:head:(verb,
                           initial:minus,
                           dsl:Loc)),
            nonloc:slash:[],
            trace:vm)).

/*
% Die nicht-zyklische Verbspur.
empty
   (trace,
    synsem:(loc:(cat:(head:(verb,
                            initial:minus,
                            dsl:(cat:(spr:Spr,
                                      comps:Comps),
                                 cont:Cont)),
                      spr:Spr,
                      comps:Comps),
                 cont:Cont),
            nonloc:slash:[],
            trace:vm)).
*/


empty 
   (trace,
    synsem:(loc:Loc,
            nonloc:slash:[Loc],
            trace:extraction)).


empty 
    (empty_determiner,
     @det(pl,weak,udef_q)).
