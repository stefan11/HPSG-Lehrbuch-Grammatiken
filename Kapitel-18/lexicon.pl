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

:- multifile     '--->'/2.
:- discontiguous '--->'/2.
:- multifile '*>'/2.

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


% Flektierbare Artikelwörter (Endungen in suffixes.pl)
ein ---> @det_stem(sg,dfk_mixed, exists_q).
jed ---> @det_stem(sg,dfk_strong,every_q).
all ---> @det_stem(pl,dfk_strong,every_q).


die    ---> @rel_pronoun(nom_or_acc,third,sg,fem).
der    ---> @rel_pronoun(gen_or_dat,third,sg,fem).

der    ---> @rel_pronoun(nom,third,sg,mas).

dessen ---> @rel_pronoun(gen,third,sg,mas_or_neu).
dem    ---> @rel_pronoun(dat,third,sg,mas_or_neu).

den    ---> @rel_pronoun(acc,third,sg,mas).

das    ---> @rel_pronoun(nom_or_acc,third,sg,neu).


dessen ---> @possessive_rel_pronoun(mas_or_neu,sg).
deren  ---> @possessive_rel_pronoun(fem,sg).


% Nominalstämme (Endungen in suffixes.pl, Flexionsklassen nach Old/Kapitel-19)

% Nomina neutr

buch     ---> @noun(neu,buch_rel,info_bearer),
              @pl_stem(a_ büch),
              @noun_flex_fk(nfk_er),
              @noun_flex_gen_e(plus),
              @noun_flex_dat_e(minus).

kind     ---> @noun(neu,kind_rel,human),
              @noun_flex_fk(nfk_er),
              @noun_flex_gen_e(plus),
              @noun_flex_dat_e(minus).

beispiel ---> @noun(neu,beispiel_rel,info_content),
              @noun_flex_fk(nfk_e1),
              @noun_flex_gen_e(minus),
              @noun_flex_dat_e(minus).

bild     ---> @relational_noun(neu,bild_rel,info_bearer),
              @noun_flex_fk(nfk_er),
              @noun_flex_gen_e(plus),
              @noun_flex_dat_e(minus).

einhorn  ---> @noun(neu,einhorn_rel,animal),
              @pl_stem(a_ einhörn),
              @noun_flex_fk(nfk_er),
              @noun_flex_gen_e(minus),
              @noun_flex_dat_e(minus).

fahrrad  ---> @noun(neu,fahrrad_rel,vehicle),
              @pl_stem(a_ fahrräd),
              @noun_flex_fk(nfk_er),
              @noun_flex_gen_e(minus),
              @noun_flex_dat_e(minus).

lied     ---> @noun(neu,lied_rel,info_content),
              @noun_flex_fk(nfk_er),
              @noun_flex_gen_e(plus),
              @noun_flex_dat_e(minus).

märchen  ---> @noun(neu,märchen_rel,info_content),
              @noun_flex_fk(nfk_1),
              @noun_flex_gen_e(minus).

eis      ---> @noun(neu,eis_rel,substance),
              synsem:loc:cont:ind:num:sg,
              @noun_flex_fk(nfk_e1),
              @noun_flex_gen_e(plus),
              @noun_flex_dat_e(minus).

% Achtung! Mädchen hat das Genus Neutrum, für Pronomenbindung
% ist allerdings feminin oder neutrum möglich.
% Das Mädchen ... Sie/es ...

mädchen  ---> @noun(neu,fem_or_neu,mädchen_rel,human),
              @noun_flex_fk(nfk_1),
              @noun_flex_gen_e(minus).


% Nomina mask

affe        ---> @noun(mas,affe_rel,animal),
                 @noun_flex_fk(nfk_n2),
                 @noun_flex_e_vor_n(minus).

aufsatz     ---> @noun(mas,aufsatz_rel,info_bearer),
                 @pl_stem(a_ aufsätz),
                 @noun_flex_fk(nfk_e1),
                 @noun_flex_gen_e(plus),
                 @noun_flex_dat_e(minus).

ball        ---> @noun(mas,ball_rel,thing),
                 @pl_stem(a_ bäll),
                 @noun_flex_fk(nfk_e1),
                 @noun_flex_gen_e(minus),
                 @noun_flex_dat_e(minus).

film        ---> @noun(mas,film_rel,info_bearer),
                 @noun_flex_fk(nfk_e1),
                 @noun_flex_gen_e(minus),
                 @noun_flex_dat_e(minus).

kran        ---> @noun(mas,kran_rel,instrument),
                 @pl_stem(a_ krän),
                 @noun_flex_fk(nfk_e1),
                 @noun_flex_gen_e(plus),
                 @noun_flex_dat_e(minus).

lügner      ---> @noun(mas,lügner_rel,human),
                 @noun_flex_fk(nfk_2).

mann        ---> @noun(mas,mann_rel,human),
                 @pl_stem(a_ männ),
                 @noun_flex_fk(nfk_er),
                 @noun_flex_gen_e(plus),
                 @noun_flex_dat_e(minus).

mitarbeiter ---> @noun(mas,mitarbeiter_rel,human),
                 @noun_flex_fk(nfk_2).

montag      ---> @noun(mas,montag_rel,time),
                 @noun_flex_fk(nfk_e1),
                 @noun_flex_gen_e(minus),
                 @noun_flex_dat_e(minus).

mörder      ---> @noun(mas,mörder_rel,human),
                 @noun_flex_fk(nfk_2).

roman       ---> @noun(mas,roman_rel,info_bearer),
                 @noun_flex_fk(nfk_e1),
                 @noun_flex_gen_e(minus),
                 @noun_flex_dat_e(minus).

sohn        ---> @noun(mas,sohn_rel),
                 @pl_stem(a_ söhn),
                 @noun_flex_fk(nfk_e1),
                 @noun_flex_gen_e(plus),
                 @noun_flex_dat_e(minus).

% Stöcker wie im bisherigen Lexikon (nfk_er).
stock       ---> @noun(mas,stock_rel,thing),
                 @pl_stem(a_ stöck),
                 @noun_flex_fk(nfk_er),
                 @noun_flex_gen_e(plus),
                 @noun_flex_dat_e(minus).

wagen       ---> @noun(mas,wagen_rel,vehicle),
                 @noun_flex_fk(nfk_1),
                 @noun_flex_gen_e(minus).


% Nomina fem

frau         ---> @noun(fem,frau_rel,human),
                  @noun_flex_fk(nfk_n5),
                  @noun_flex_e_vor_n(plus).

speisekammer ---> @noun(fem,speisekammer_rel,nongeo_location),
                  @noun_flex_fk(nfk_n5),
                  @noun_flex_e_vor_n(minus).

tochter      ---> @relational_noun(fem,tochter_rel,human),
                  @pl_stem(a_ töchter),
                  @noun_flex_fk(nfk_4).

überraschung ---> @noun(fem,überraschung_rel,situation),
                  @noun_flex_fk(nfk_n5),
                  @noun_flex_e_vor_n(plus).

wurst        ---> @noun(fem,wurst_rel,food),
                  @pl_stem(a_ würst),
                  @noun_flex_fk(nfk_e3).

zeitschrift  ---> @noun(fem,zeitschrift_rel,info_bearer),
                  @noun_flex_fk(nfk_n5),
                  @noun_flex_e_vor_n(plus).


% adjektivisch flektierte Nomina
% Die Flexionsinformation ist identisch mit der der Adjektive,
% außer daß das Genus nie neutrum ist, da Beamte immer mas
% oder fem sind.
%
% Die Endungen kommen aus der Tabelle der attributiven Adjektive.
% Formen ohne Artikel braucht man z.B. in Kopulakonstruktionen:
%
% Er ist Beamter.
% Er ließ ihn Beamten werden.

beamt ---> @adj_noun(beamter_rel,human).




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

% Expletivum

es    ---> expl_pronoun.

% Possessivpronomina

% Syntaktische Eigenschaften erst, dann semantische sein = mas, ihr = fem

mein ---> @possessive_stem(first, sg,genus).
dein ---> @possessive_stem(second,sg,genus).
sein ---> @possessive_stem(third, sg,mas_or_neu).
ihr  ---> @possessive_stem(third, sg,fem).


aicke ---> @proper_noun(fem_or_mas,(a_ 'Aicke'),human).

conny ---> @proper_noun(fem_or_mas,(a_ 'Conny'),human).

% Verben

% Menschen und Elefanten?
arbeit  ---> @intrans_verb(arbeiten_rel,activity,agentive),
            @vflex_fk(v_weak),

            @vflex_ep(plus),
            @vflex_sm(minus),
            @vflex_pl_n(minus),
            @vflex_em(minus),
            @vflex_bet1(plus).

% Hunde und auch Menschen
% bellen ist iterativ, aber als Dauerverhalten atelisch, daher Activity. Ein einzelnes Bellen wäre semelfaktiv.
bell    ---> @intrans_verb(bellen_rel,activity,agentive),
            @vflex_fk(v_weak),
 
            @vflex_ep(minus),
            @vflex_sm(minus),
            @vflex_pl_n(minus),
            @vflex_em(minus),
            @vflex_bet1(plus).

lach    ---> @intrans_verb(lachen_rel,activity,agentive),
            @vflex_fk(v_weak),
 
            @vflex_ep(minus),
            @vflex_sm(minus),
            @vflex_pl_n(minus),
            @vflex_em(minus),
            @vflex_bet1(plus).


renn   ---> @intrans_verb(rennen_rel,activity,agentive),
           @past_stem(a_ rann),
           @part_stem(a_ rann),
            
           @vflex_fk(mixed),
           
           @vflex_ep(minus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).


% schlafen ist ein Grenzfall zwischen Activity und stage-level State. Ich habe Activity gewählt (Imperativ und Progressiv gehen).
schlaf ---> @intrans_verb(schlafen_rel,activity,agentive),
           @pres2_stem(a_ schläf),
           @past_stem(a_ schlief),
            
           @vflex_fk(v_strong),
           @vflex_ep(minus),
           @vflex_evp(minus),
           @vflex_epp(plus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).

tanz   ---> @intrans_verb(tanzen_rel,activity,agentive),
           @vflex_fk(v_weak),
 
           @vflex_ep(minus),
           @vflex_sm(plus),
           @vflex_pl_n(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).


sterb  ---> @intrans_unacc_verb(sterben_rel,achievement,anything),
           @pres2_stem(a_ stirb),
           @past_stem(a_ starb),
           @part_stem(a_ storb),
           
           @conj_stem(a_ stürb),
           @imp2_stem,
           @vflex_fk(v_strong),
              
           @vflex_ep(minus),
           @vflex_evp(minus),
           @vflex_epp(plus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).

regn  --->  @expl_np_verb(regnen_rel),
           @vflex_fk(v_weak),
 
           @vflex_ep(plus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).

% eigentlich würde man hier `auffallen' nehmen, aber das ist leider ein Partikelverb.
geling ---> @np_np_unacc_verb(dat,gelingen_rel,achievement,anything,agentive),
           @past_stem(a_ gelang),
           @part_stem(a_ gelung),
              
           @conj_stem(a_ geläng),
              
           @vflex_fk(v_strong),
              
           @vflex_ep(minus),
           @vflex_epp(plus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
%          @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(minus).


% der Wind?
spiel  ---> @intrans_verb(spielen_rel,activity,agentive),
            @vflex_fk(v_weak),

            @vflex_ep(minus),
            @vflex_sm(minus),
            @vflex_pl_n(minus),
            @vflex_em(minus),
            @vflex_bet1(plus).


grau  ---> @subjlos_verb(dat,grauen_rel,state,human),
           @vflex_fk(v_weak),
 
           @vflex_ep(minus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).

% Die Tablette hilft. Das Buch hilft mir.
% ? Der Plan hilft mir. Erst mal Objekt
% helfen und jagen sind atelisch und dynamisch, also Activity. Bei jagen ist das Ziel offen, es gibt keinen inhärenten Endpunkt.
% Sie half ihm stundenlang. ist eine Aktivität, atelisch, ohne Resultat. Das ist die Lesart, die ich für helfen_rel angesetzt hatte.
% Sie half ihm (und damit war sein Problem gelöst). ist erfolgsimplizierend und hat einen Resultatszustand: Ihm ist geholfen = sein Problem ist behoben, er ist nicht mehr in Not.
helf   ---> @np_np_dat_verb(helfen_rel,accomplishment_or_achievement_or_activity,object,agentive),

           @pres2_stem(a_ hilf),
           @past_stem(a_ half),
           @part_stem(a_ holf),
           @conj_stem(a_ hülf),
           @imp2_stem,
           
           @vflex_fk(v_strong),
           
           @vflex_ep(minus),
           @vflex_evp(minus),
           @vflex_epp(plus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).


% helfen und jagen sind atelisch und dynamisch, also Activity. Bei jagen ist das Ziel offen, es gibt keinen inhärenten Endpunkt.
jag    ---> @trans_verb(jagen_rel,activity,agentive,agentive),
           @vflex_fk(v_weak),
 
           @vflex_ep(minus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).


kenn  --->  @trans_verb(kennen_rel,state,agentive,anything),
           @past_stem(a_ kann),
           @part_stem(a_ kann),
            
           @vflex_fk(mixed),
           
           @vflex_ep(minus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).

les  ---> @trans_verb(lesen_rel,accomplishment_or_activity,agentive,info_bearer),
         @pres2_stem(a_ lies),

         @past_stem(a_ las),
         @part_stem(a_ les),
         @conj_stem(a_ läs),
         @imp2_stem,
         @vflex_fk(v_strong),
           
         @vflex_ep(minus),
         @vflex_evp(minus),
         @vflex_epp(plus),
         @vflex_sm(plus),
         @vflex_pl_n(minus),
         @vflex_spe(plus),
         @vflex_tm(minus),
         @vflex_em(minus),
         @vflex_bet1(plus).

% schmelzen ist graduell und hat einen Endpunkt (in einer Stunde schmelzen), daher Accomplishment. Mit arg02 ist das Subjekt vermutlich das Thema (unakkusativ).
schmelz ---> @intrans_unacc_verb(schmelzen_rel,accomplishment,thing_or_substance),
         @pres2_stem(a_ schmilz),

         @past_stem(a_ schmolz),
         @part_stem(a_ schmolz),
         @conj_stem(a_ schmölz),
         @imp2_stem,
         @vflex_fk(v_strong),
           
         @vflex_ep(minus),
         @vflex_evp(minus),
         @vflex_epp(plus),
         @vflex_sm(plus),
         @vflex_pl_n(minus),
         @vflex_spe(minus),
         @vflex_tm(minus),
         @vflex_em(minus),
         @vflex_bet1(plus).

lieb  ---> @trans_verb(lieben_rel,state,agentive,anything),
           @vflex_fk(v_weak),
            
           @vflex_ep(minus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).

mal   ---> @trans_verb(malen_rel,accomplishment_or_activity,agentive,anything),
           @vflex_fk(v_weak),
 
           @vflex_ep(minus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).

% nehmen und widersprechen habe ich als punktuell (Achievement) eingestuft. Widersprechen könnte man auch als Activity lesen, wenn man es als Sprechhandlung mit Dauer versteht.
nehm  ---> @trans_verb(nehmen_rel,achievement,agentive,object),
           @pres2_stem(a_ nimm),

           @past_stem(a_ nahm),
           @part_stem(a_ nomm),
           @conj_stem(a_ nähm),
           @imp2_stem,
           @vflex_fk(v_strong),
            
           @vflex_ep(minus),
           @vflex_epp(plus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).


reparier  ---> @trans_verb(reparieren_rel,accomplishment,human,thing),
              @vflex_fk(v_weak),
 
              @vflex_ep(minus),
              @vflex_sm(minus),
              @vflex_pl_n(minus),
              @vflex_em(minus),
              @vflex_bet1(minus).

% Menschen und Kängurus
% schlagen ist semelfaktiv (einzelner Schlag, iterierbar), mit Plural- oder Mehrfachlesart auch Activity.
% Er schlug ihn. (einmal): semelfaktiv, kein Resultat
% Er schlug den Gegner. (besiegen): Achievement bzw. Accomplishment, mit Resultat „besiegt"
schlag ---> @trans_verb(schlagen_rel,accomplishment_or_achievement_or_activity_or_semelfactive,agentive,agentive),
           @pres2_stem(a_ schläg),
           @past_stem(a_ schlug),
           @part_stem(a_ schlag),
           
           @vflex_fk(v_strong),
           
           @vflex_ep(minus),
           @vflex_evp(minus),
           @vflex_epp(plus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).

% Vögel und Menschen. Der Wind?
sing  ---> @trans_verb(singen_rel,accomplishment_or_activity,agentive,info_content),
           @past_stem(a_ sang),
           @part_stem(a_ sung),
              
           @conj_stem(a_ säng),
              
           @vflex_fk(v_strong),
              
           @vflex_ep(minus),
           @vflex_epp(plus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
%          @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).


%vorschlagen
schlag ---> @trans_verb(vorschlagen_rel,accomplishment_or_achievement,a_ vor),
           @pres2_stem(a_ schläg),
           @past_stem(a_ schlug),
           @part_stem(a_ schlag),
           
           @vflex_fk(v_strong),
           
           @vflex_ep(minus),
           @vflex_evp(minus),
           @vflex_epp(plus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).


% Sind LLMs agentive? Darüber denken wir lieber nicht weiter nach.
% Ob Codex eingeschnappt ist, wenn er das hier liest?
% Er/sie/es kann ja Bescheid sagen, wenn es passiert ist.
% nehmen und widersprechen habe ich als punktuell (Achievement) eingestuft. Widersprechen könnte man auch als Activity lesen, wenn man es als Sprechhandlung mit Dauer versteht.
widersprech  ---> @np_np_dat_verb(widersprechen_rel,achievement,agentive,agentive),
            @pres2_stem(a_ widersprich),
            @past_stem(a_ widersprach),
            @part_stem(a_ widersproch),
            @conj_stem(a_ widerspräch),
            @imp2_stem,
            @vflex_fk(v_strong),
            
            @vflex_ep(minus),
            @vflex_evp(minus),
            @vflex_epp(plus),
            @vflex_sm(minus),
            @vflex_pl_n(minus),
%            @vflex_spe(minus),
            @vflex_tm(minus),
            @vflex_em(minus),
            @vflex_bet1(minus).


% Ditransitive Verben
erzähl  ---> @ditrans_verb(erzählen_rel,accomplishment,agentive,agentive,info_content),
            @vflex_fk(v_weak),
            
            @vflex_ep(minus),
            @vflex_sm(minus),
            @vflex_pl_n(minus),
            @vflex_spe(minus),
            @vflex_tm(minus),
            @vflex_em(minus),
            @vflex_bet1(minus).

geb  ---> @ditrans_verb(geben_rel,achievement,agentive,agentive,object),
         @pres2_stem(a_ gib),
         @past_stem(a_ gab),
         @part_stem(a_ geb),
         @conj_stem(a_ gäb),
         @imp2_stem,
            
         @vflex_fk(v_strong),
            
         @vflex_ep(minus),
         @vflex_evp(minus),
         @vflex_epp(plus),
         @vflex_sm(minus),
         @vflex_pl_n(minus),
         @vflex_spe(minus),
         @vflex_tm(minus),
         @vflex_em(minus),
         @vflex_bet1(plus).

% Kann man Affen etwas schenken?
schenk ---> @ditrans_verb(schenken_rel,achievement,human,agentive,object),
            @vflex_fk(v_weak),

            @vflex_ep(minus),
            @vflex_sm(minus),
            @vflex_pl_n(minus),
            @vflex_spe(minus),
            @vflex_tm(minus),
            @vflex_em(minus),
            @vflex_bet1(plus).


denk  ---> @np_pp_verb(an_pform,acc,denken_an_rel,activity,agentive,anything),
          @past_stem(a_ dach),
          @part_stem(a_ dach),
          
          @vflex_fk(v_weak),
          @vflex_ep(minus),
          @vflex_sm(minus),
          @vflex_pl_n(minus),
          @vflex_spe(minus),
          @vflex_tm(minus),
          @vflex_em(minus),
          @vflex_bet1(plus).



fetz ---> @np_or_cp_verb(fetzen_rel,state,anything),
          @vflex_fk(v_weak),
          @vflex_ep(minus),
          @vflex_sm(plus),
          @vflex_pl_n(minus),
          @vflex_spe(minus),
          @vflex_tm(minus),
          @vflex_em(minus),
          @vflex_bet1(plus).

% Dass Aicke lacht, freut mich.
freu ---> @cp_np_verb(freuen_rel,state),
          @vflex_fk(v_weak),
          @vflex_ep(minus),
          @vflex_sm(minus),
          @vflex_pl_n(minus),
          @vflex_spe(minus),
          @vflex_tm(minus),
          @vflex_em(minus),
          @vflex_bet1(plus).

glaub ---> @glauben_denken_verb(glauben_rel,state,agentive),
          @vflex_fk(v_weak),
          @vflex_ep(minus),
          @vflex_sm(minus),
          @vflex_pl_n(minus),
          @vflex_spe(minus),
          @vflex_tm(minus),
          @vflex_em(minus),
          @vflex_bet1(plus).





% Modalverben

dürf   ---> @modal_verb(dürfen_rel),
           @pres2_stem(a_ darf),
 
           @past_stem(a_ durf),
           @part_stem(a_ durf),
           @conj_stem(a_ dürf),

           @vflex_fk(modal),
           
           @vflex_ep(minus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).

könn   ---> @modal_verb(können_rel),
           @pres2_stem(a_ kann),
 
           @past_stem(a_ konn),
           @part_stem(a_ konn),
           @conj_stem(a_ könn),
           
           @vflex_fk(modal),
           
           @vflex_ep(minus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).

müss   ---> @modal_verb(müssen_rel),
           @pres2_stem(a_ muss),
 
           @past_stem(a_ muss),
           @part_stem(a_ muss),
           
           @conj_stem(a_ müss),

           @vflex_fk(modal),
            
           @vflex_ep(minus),
           @vflex_sm(plus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).

woll  ---> @modal_verb(wollen_rel),
           @pres2_stem(a_ will),
 
           @vflex_fk(modal),
            
           @vflex_ep(minus),
           @vflex_sm(minus),
           @vflex_pl_n(minus),
           @vflex_spe(minus),
           @vflex_tm(minus),
           @vflex_em(minus),
           @vflex_bet1(plus).

% Kann man Affen etwas versprechen?
versprech ---> ( @np_v_subj_ditrans_control_verb(versprechen_rel,achievement,human)
               ; @np_np_v_subj_control_verb(dat,versprechen_rel,achievement,human,agentive)
               ),
              @pres2_stem(a_ versprich),

              @past_stem(a_ versprach),
              @part_stem(a_ versproch),
              
              @conj_stem(a_ verspräch),
              @imp2_stem,
              @vflex_fk(v_strong),
              
              @vflex_ep(minus),
              @vflex_evp(minus),
              @vflex_epp(plus),
              @vflex_sm(minus),
              @vflex_pl_n(minus),
              @vflex_spe(minus),
              @vflex_tm(minus),
              @vflex_em(minus),
              @vflex_bet1(minus).

versuch   ---> @np_v_subj_control_verb(versuchen_rel,_,human),
              @vflex_fk(v_weak),
 
              @vflex_ep(minus),
              @vflex_sm(minus),
              @vflex_pl_n(minus),
              @vflex_spe(minus),
              @vflex_tm(minus),
              @vflex_em(minus),
              @vflex_bet1(minus).


% Objektkontrollverben
erlaub    ---> @np_np_v_obj_control_verb(dat,erlauben_rel,achievement,human,human),
              @vflex_fk(v_weak),
              
              @vflex_ep(minus),
              @vflex_sm(minus),
              @vflex_pl_n(minus),
              @vflex_em(minus),
              @vflex_bet1(minus).

zwing     ---> @np_np_v_obj_control_verb(zwingen_rel,accomplishment,human,agentive),
              @past_stem(a_ zwang),
              @part_stem(a_ zwung),
              
              @conj_stem(a_ zwäng),
 
              @vflex_fk(v_strong),
              
              @vflex_ep(minus),
              @vflex_evp(minus),
              @vflex_epp(plus),
              @vflex_sm(minus),
              @vflex_pl_n(minus),
              @vflex_spe(minus),
              @vflex_tm(minus),
              @vflex_em(minus),
              @vflex_bet1(plus).


% Subjektanhebungsverben

% obligatorisch kohärent
schein --->   @coherent_subject_raising_verb(scheinen_rel),
              synsem:loc:cat:head:vform:fin,        % *Karl wird zu schlafen scheinen.
                                                    % *Karl hat zu schlafen geschienen.
              @past_stem(a_ schien),
 
              @vflex_fk(v_strong),
                
              @vflex_ep(minus),
              @vflex_evp(minus),
              @vflex_epp(plus),
              @vflex_sm(minus),
              @vflex_pl_n(minus),
              @vflex_spe(minus),
              @vflex_tm(minus),
              @vflex_em(minus),
              @vflex_bet1(plus).

% optional kohärent
beginn --->    @phase_verb(beginnen_rel),
              @past_stem(a_ begann),
              @part_stem(a_ begonnen),
              @conj_stem(a_ begänn),
              
              @vflex_fk(v_strong),
              
              @vflex_ep(minus),
              @vflex_evp(minus),
              @vflex_epp(plus),
              @vflex_sm(minus),
              @vflex_pl_n(minus),
              @vflex_spe(minus),
              @vflex_tm(minus),
              @vflex_em(minus),
              @vflex_bet1(minus).



% AcI-Verben

seh       ---> @aci_verb(sehen_rel,agentive),
              @pres2_stem(a_ sieh),

              @past_stem(a_ sah),
              @part_stem(a_ seh),
              
              @conj_stem(a_ säh),
              @imp2_stem,
              @vflex_fk(v_strong),
              
              @vflex_ep(minus),
              @vflex_evp(minus),
              @vflex_epp(plus),
              @vflex_sm(minus),
              @vflex_pl_n(minus),
              @vflex_spe(minus),
              @vflex_tm(minus),
              @vflex_em(minus),
              @vflex_bet1(plus).


lass    ---> ( @aci_verb(lassen_rel,agentive)
            ;
               @lassen_passive(agentive)
            ),
            @pres2_stem(a_ läss),

            @past_stem(a_ ließ),
            @part_stem(a_ lass),
            
            @vflex_fk(v_strong),
            
            @vflex_ep(minus),
            @vflex_evp(minus),
            @vflex_epp(plus),
            @vflex_sm(plus),
            @vflex_pl_n(minus),
            @vflex_spe(minus),
            @vflex_tm(minus),
            @vflex_em(minus),
            @vflex_bet1(plus).



% Hilfsverben
% Einträge für Futur-Hilfsverb und Passiv (kommt im nächsten Kapitel)

werde    ---> @werden(first,  sg, pres_ind_conj).
wirst    ---> @werden(second, sg, pres_ind).
wird     ---> @werden(third,  sg, pres_ind).

werden   ---> @werden(first_or_third, pl, pres_ind_conj).
werdet   ---> @werden(second,         pl, pres_ind_conj).

werde    ---> @werden(third,          sg, pres_conj).  % first person listed above, reduces ambiguity
werdest  ---> @werden(second,         sg, pres_conj).

wurde    ---> @werden(first_or_third, sg, past_ind).
wurdest  ---> @werden(second,         sg, past_ind).
wurden   ---> @werden(first_or_third, pl, past_ind).
wurdet   ---> @werden(second,         pl, past_ind).


würde    ---> @werden(first_or_third, sg, past_conj).
würdest  ---> @werden(second,         sg, past_conj).


% Es gibt keine infiniten Formen für das Futur-Hilfsverb.
% Die folgenden sind nur fürs Passiv:
%
% PVP geht:
% Der Weltmeister wird geschlagen.
% Der Weltmeister wird geschlagen werden.
% Geschlagen wird der Weltmeister werden.
werden   ---> @werden(bse_or_inf).

% PVP mit worden ist unakzeptabel:
%
% * Zu reparieren versucht ist der Kran worden
% * Geschlagen ist der Weltmeister worden.
worden   ---> @werden_pas(ppp),
              synsem:loc:cat:arg_st:hd:arg:nonloc:slash:e_list.


bin   ---> @sein(first, sg, pres_ind).
bist  ---> @sein(second,sg, pres_ind).
ist   ---> @sein(third, sg, pres_ind).

sind  ---> @sein(first_or_third, pl, pres_ind).
seid  ---> @sein(second,         pl, pres_ind).

sei   ---> @sein(first_or_third, sg, pres_conj).
seist ---> @sein(second,         sg, pres_conj).

seien ---> @sein(first_or_third, pl, pres_conj).
seiet ---> @sein(second,         pl, pres_conj).

war   ---> @sein(first_or_third, sg, past_ind).
warst ---> @sein(second,         sg, past_ind).

waren ---> @sein(first_or_third, pl, past_ind).
wart  ---> @sein(second,         pl, past_ind).

wäre   ---> @sein(first_or_third, sg, past_conj).
wärest ---> @sein(second,         sg, past_conj).

wären ---> @sein(first_or_third, pl, past_conj).
wärt  ---> @sein(second,         pl, past_conj).


gewesen  ---> @sein(ppp).

sein     ---> @sein(bse_or_inf).



% Dativpassiv-Hilfsverb


bekomm  ---> dative_passive_aux_verb,
            @past_stem(a_ bekam),
            @part_stem(a_ bekomm),
            @conj_stem(a_ bekäm),
            
            @vflex_fk(v_strong),
            
            @vflex_ep(minus),
            @vflex_evp(minus),
            @vflex_epp(plus),
            @vflex_sm(minus),
            @vflex_pl_n(minus),
            @vflex_spe(minus),
            @vflex_tm(minus),
            @vflex_em(minus),
            @vflex_bet1(minus).



% Perfekt-Hilfsverb

hab     ---> (haben_perfect;
             modal_haben),
            @pres2_stem(a_ ha),
            @past_stem(a_ hat),
            @part_stem(a_ hab),
            @conj_stem(a_ hät),
            
            @vflex_fk(mixed),
            
            @vflex_ep(minus),
            @vflex_sm(minus),
            @vflex_pl_n(minus),
            @vflex_spe(minus),
            @vflex_tm(minus),
            @vflex_em(minus),
            @vflex_bet1(plus).



an --->
(subj_isect_modifying_particle,
 rels:[gerichtet_auf]).
            
los --->
(subj_less_scopal_modifying_particle,
 rels:[beginnen_rel]).

herum --->
(subj_less_scopal_modifying_particle,
 rels:[herum_rel]).


vor ---> @non_trans_particle(a_ vor).

% im Voraus: vor-schlafen, vor-vor-schenken
vor --->
(unrestricted_scopal_modifying_particle,
 rels:[vor_rel]).



% Das ist ein Trick, der gebraucht wird,
% damit eine eigentlich syntaktische Regel im Lexikon angewendet werden
% kann. Ohne diesen Trick würde man in Trale die Partikelverben und entsprechende
% Derivationsformen nur mit einem Leerzeichen zwischen Partikel und Verb/Adjektiv/Nomen
% analysieren können.

% In den entsprechenden Lexikonregeln wird eine Tochter als `particle' spezifiziert,
% womit dann auch der phonologische Beitrag zugreifbar ist und mit
%
% morphs
%  X becomes (Y,X).
%
% in die orthographische Form des Wortes integriert werden kann.

particle *>
 ((phon:[a_ an],
   subj_isect_modifying_particle,
   rels:hd:gerichtet_auf)
 ;
  (phon:[a_ los],
   subj_less_scopal_modifying_particle,
   rels:hd:beginnen_rel)
 ;
  (phon:[a_ herum],
   subj_less_scopal_modifying_particle,
   rels:hd:herum_rel)
 ;
   (phon:[a_ vor],
    @non_trans_particle(a_ vor))
 ;
   (phon:[a_ vor],
    unrestricted_scopal_modifying_particle,
    rels:hd:vor_rel)).

an  ---> @comp_prep(an_pform, acc).
auf ---> @comp_prep(auf_pform,acc).
für ---> @comp_prep(für_pform,acc).
von ---> @comp_prep(von_pform,dat).
zu  ---> @comp_prep(zu_pform, dat).

% von ---> passive_preposition.


in ---> @location_noun_mod_prep(in_rel).
in ---> @location_verb_mod_prep(in_rel).

% an einem Montag
an ---> @location_verb_mod_prep(an_rel).



interessant ---> @np_adj(interessant_rel).
klug        ---> @np_adj(klug_rel).
klein       ---> @np_adj(klein_rel).
schön       ---> @np_adj(schön_rel).

treu        ---> @np_np_adj(dat,treu_rel).

schwierig   ---> @np_adj(schwierig_rel).
stolz       ---> @np_pp_adj(auf_pform,acc,stolz_auf_rel).

mutmaßlich  ---> @scopal_adj(mutmaßlich_rel).



angeblich ---> @scopal_adv(angeblich_rel).

nicht ---> @scopal_adv(nicht_rel).

wahrscheinlich ---> @scopal_adv(wahrscheinlich_rel).

oft ---> @isect_adv(oft_rel).

gestern ---> @temp_adv(gestern_rel).
jetzt   ---> @temp_adv(jetzt_rel).
heute   ---> @temp_adv(heute_rel).
morgen  ---> @temp_adv(morgen_rel).

immer   ---> @temp_adv(immer_rel).

genug  ---> @isect_adv(genug_rel,accomplishment).
leicht ---> @isect_adv(leicht_rel). % sollte über Lexikonregel lizenziert werden


dass ---> @complementizer(dass).



empty
   v_trace.


empty 
   e_trace.


empty 
    (empty_determiner,
     @det(pl,weak,udef_q)).
