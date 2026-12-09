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

das ---> @det(nom_or_acc,sg,neu,def_q).

die ---> @det(nom_or_acc,sg,fem,def_q).

% wir gedenken der Frau
% wir helfen der Frau
der ---> @det(gen_or_dat,sg,fem,def_q).

der ---> @det(nom,sg,mas,def_q).

% dem Mann/Buch
dem --->  @det(dat,sg,mas_or_neu,def_q).

% den Mann
den ---> @det(acc,sg,mas,def_q).

des ---> @det(gen,sg,mas_or_neu,def_q).

jede  ---> @det(nom_or_acc,sg,fem,every_q).

jedem ---> @det(dat,sg,mas_or_neu,every_q).

jeder ---> @det(gen_or_dat,sg,fem,every_q).

jeder ---> @det(nom,sg,mas,every_q).

jedes ---> @det(nom_or_acc,sg,neu,every_q).



ein ---> @det(nom,sg,mas_or_neu,exists_q).

ein ---> @det(acc,sg,neu,exists_q).

eine ---> @det(nom_or_acc,sg,fem,exists_q).

einen ---> @det(acc,sg,mas,exists_q).

eines ---> @det(gen,sg,mas_or_neu,exists_q).

% Syntaktische Eigenschaften erst, dann semantische sein = mas, ihr = fem
ihr   ---> @possessive(nom_or_acc,sg,neu,third,sg,fem).
ihr   ---> @possessive(nom,       sg,mas,third,sg,fem).
ihren ---> @possessive(acc,       sg,mas,third,sg,fem).
ihre  ---> @possessive(nom_or_acc,sg,fem,third,sg,fem).
ihrer ---> @possessive(gen_or_dat,sg,fem,third,sg,fem).

sein   ---> @possessive(nom_or_acc,sg,neu,third,sg,mas_or_neu).
sein   ---> @possessive(nom,       sg,mas,third,sg,mas_or_neu).
seinen ---> @possessive(acc,       sg,mas,third,sg,mas_or_neu).
seine  ---> @possessive(nom_or_acc,sg,fem,third,sg,mas_or_neu).
seiner ---> @possessive(gen_or_dat,sg,fem,third,sg,mas_or_neu).


die    ---> @rel_pronoun(nom_or_acc,third,sg,fem).
der    ---> @rel_pronoun(gen_or_dat,third,sg,fem).

der    ---> @rel_pronoun(nom,third,sg,mas).

dessen ---> @rel_pronoun(gen,third,sg,mas_or_neu).
dem    ---> @rel_pronoun(dat,third,sg,mas_or_neu).

den    ---> @rel_pronoun(acc,third,sg,mas).

das    ---> @rel_pronoun(nom_or_acc,third,sg,neu).


dessen ---> @possessive_rel_pronoun(mas_or_neu,sg).
deren  ---> @possessive_rel_pronoun(fem,sg).


interessante ---> @attr_adj(interessant_rel).

kleine       ---> @attr_adj(klein_rel).

kluge        ---> @attr_adj(klug_rel).

treue        ---> @attr_adj_np(treu_rel,dat).

mutmaßliche  ---> @scopal_attr_adj(mutmaßlich_rel).

schwierige   ---> @attr_adj(schwierig_rel).



affe   ---> @noun(nom,       mas,sg,affe_rel,animal).
affen  ---> @noun(gen_or_dat_or_acc,mas,sg,affe_rel,animal).
affen  ---> @noun(case,      mas,pl,affe_rel,animal).

ball ---> @noun(nom_or_dat_or_acc,mas,sg,ball_rel,thing).

beispiel ---> @noun(nom_or_dat_or_acc,neu,sg,beispiel_rel,info_content).

bild   ---> @relational_noun(nom_or_dat_or_acc,neu,sg,bild_rel,info_bearer).

buch   ---> @noun(nom_or_dat_or_acc,neu,sg,buch_rel,info_bearer).

buches ---> @noun(gen,neu,sg,buch_rel,info_bearer).

einhorn ---> @noun(nom_or_dat_or_acc,neu,sg,einhorn_rel,animal).

einhorns ---> @noun(gen,neu,sg,einhorn_rel,animal).

fahrrad  ---> @noun(nom_or_dat_or_acc,neu,sg,fahrrad_rel,vehicle).

film ---> @noun(nom_or_dat_or_acc,mas,sg,film_rel,info_bearer).

frau ---> @noun(case,fem,sg,frau_rel,human).

kind   ---> @noun(nom_or_dat_or_acc,neu,sg,kind_rel,human).

kindes ---> @noun(gen,neu,sg,kind_rel,human).

mann ---> @noun(nom_or_dat_or_acc,mas,sg,mann_rel,human).

mannes ---> @noun(gen,mas,sg,mann_rel,human).

mörder  ---> @noun(nom_or_dat_or_acc,mas,sg,mörder_rel,human).

mörders ---> @noun(gen,mas,sg,mörder_rel,human).

mitarbeiter ---> @noun(nom_or_dat_or_acc,mas,sg,mitarbeiter_rel,human).

mitarbeiters ---> @noun(gen,mas,sg,mitarbeiter_rel,human).

roman ---> @noun(nom_or_dat_or_acc,mas,sg,roman_rel,info_bearer).

romans ---> @noun(gen,mas,sg,roman_rel,info_bearer).

speisekammer ---> @noun(case,fem,sg,speisekammer_rel,nongeo_location).

stock   ---> @noun(nom_or_dat_or_acc,mas,sg,stock_rel,thing).

stockes ---> @noun(gen,mas,sg,stock_rel,thing).

tochter ---> @relational_noun(case,fem,sg,tochter_rel,human).

eis   ---> @noun(nom_or_dat_or_acc,neu,sg,eis_rel,substance).

eises ---> @noun(gen,neu,sg,eis_rel,substance).

wurst ---> @noun(case,fem,sg,wurst_rel,food).


ich ---> @pers_pronoun(nom,first,sg,mas).

er  ---> @pers_pronoun(nom,third,sg,mas).

ihm ---> @pers_pronoun(dat,third,sg,mas).

ihn ---> @pers_pronoun(acc,third,sg,mas).

sie ---> @pers_pronoun(nom_or_acc,third,sg,fem).

aicke ---> @proper_noun(fem_or_mas,'Aicke',human).

conny ---> @proper_noun(fem_or_mas,'Conny',human).


bellt   ---> @np_verb(bellen_rel,agentive).

lacht   ---> @np_verb(lachen_rel,agentive).

schläft ---> @np_verb(schlafen_rel,agentive).

schmilzt ---> @np_verb(schmelzen_rel,thing_or_substance).

spielt  ---> @np_verb(spielen_rel,agentive).

graut   ---> @subjlos_np_verb(dat,grauen_rel,human).


jagt  ---> @np_np_verb(jagen_rel,agentive,agentive).

kenne ---> @np_np_verb(kennen_rel,agentive,anything).

kennt ---> @np_np_verb(kennen_rel,agentive,anything).

male ---> @np_np_verb(malen_rel,agentive,anything).

malt ---> @np_np_verb(malen_rel,agentive,anything).

liebt ---> @np_np_verb(lieben_rel,agentive,anything).

nimmt ---> @np_np_verb(nehmen_rel,agentive,object).

gab   ---> @np_np_np_verb(geben_rel,agentive,agentive,object).

gibt  ---> @np_np_np_verb(geben_rel,agentive,agentive,object).


denkt ---> @np_pp_verb(an_pform,acc,denken_an_rel,agentive,anything).


an  ---> @comp_prep(an_pform,acc).
von ---> @comp_prep(von_pform,dat).


in ---> @location_noun_mod_prep(in_rel).
in ---> @location_verb_mod_prep(in_rel).


% NP-/Satzargument mit unterspezifiziertem Linking.
fetzt ---> @np_or_cp_verb(fetzen_rel).

glaubt ---> @glauben_denken_verb(glauben_rel,agentive).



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
