% -*- coding: utf-8; mode: trale-prolog -*-

% Die Gym-Sätze stehen als ts_gym/8 in test_items_gym.pl.

% ts(Number, Sentence, Root, Parses, Scopes, Generated, Generated_with_soft_constraints, Comment).
% Both generation fields contain expected counts in parsing-reading order.
% Generated: raw grammar, without weighted LP/soft-constraint rejection.
% Generated_with_soft_constraints: generation with weighted LP/soft constraints.
% Initially both fields copy the previous expectation; variables remain unreviewed.

% ts(Nr, Satz, Root, Parses, Skopuslesarten, Generiert, _GeneratedSoft, Kommentar),var(Generiert),write(Nr),p_and_g(Satz,Root),order,fail,nl,nl. 

% Beispiele, die Permutationen voneinander sind, muss man nicht erneut testen.
% skip_generator_test([37,43,47,53,54,55,133,134,135,137,139,140]).

% Diese Wortform darf auch durch Lexikonregeln nicht erzeugt werden.
% geschlafene und gegraute existieren jetzt für die Partikelverben. =:-(
unknown_words([geholfene,geregnete,gedurft,gehabte,seiende,wordene]).

% Bei Beispielen mit mehreren Analysen kann man nur von einer bestimmten generieren lassen.
% generate_only([[66,1]]).

% Im Skopusfeld kann stehen
% [utool_error(distinct_quantifiers)]
% ts(1, "Beispielsatz.", @decl, 1, [utool_error(distinct_quantifiers)], _Generated, _GeneratedSoft, '').
%
% Damit wird genau dieser Utool-Fehler erwartet; der Variablenname `x4` darf abweichen. Andere Fehler, eine falsche Parse-Anzahl oder das Ausbleiben des erwarteten Fehlers bleiben Abweichungen.

% Für mehrere Analysen geht etwa:

% [1, utool_error(distinct_quantifiers)]



ts(1,"Der Affe schläft.",@decl,1,[1],[4],[2],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(2,"der Affe das Kind kennt",@root,1,[],[4],[2],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(3,"der Affe an das Kind denkt",@root,1,[],[4],[4],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(4,"Ihm graut.",@decl,1,[1],[1],[1],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen').
ts(5,"Der Affe graut",@root,0,[],[],[],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen').
ts(6,"Affe schläft",@root,0,[],[],[],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen').
ts(7,"der Affe kennt",@root,0,[],[],[],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(8,"an das Kind schläft",@root,0,[],[],[],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(9,"an das Kind den Affe kennt",@root,0,[],[],[],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(10,"Die Tochter des Mannes schläft.",@decl,1,[1],[8],[4],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(11,"die Tochter Mannes",@root,0,[],[],[],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(12,"der kleine Affe",@root,1,[],[4],[4],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Spezifikator-Strukturen, Kopf-Adjunkt-Strukturen').
ts(13,"kleine der Affe",@root,0,[],[],[],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Spezifikator-Strukturen, Kopf-Adjunkt-Strukturen').
ts(14,"kleine Affe der",@root,0,[],[],[],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Spezifikator-Strukturen, Kopf-Adjunkt-Strukturen').
ts(15,"Das Eis in der Speisekammer schmilzt.",@decl,1,[1],[1],[1],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Spezifikator-Strukturen, Kopf-Adjunkt-Strukturen').
ts(16,"das Eis in schmilzt",@root,0,[],[],[],'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Spezifikator-Strukturen, Kopf-Adjunkt-Strukturen').

ts(17,"Jede Tochter eines Mitarbeiters schläft.",@decl,1,[2],[8],[4],'Kapitel 5: Semantik, Skopus').
ts(18,"der mutmaßliche Affe",@root,1,[],[4],[4],'Kapitel 5: Semantik, Skopus').
ts(19,"Sein Affe schläft.",@decl,1,[1],[4],[2],'Kapitel 5: Semantik, Skopus').
ts(20,"Der angeblich kleine Affe schläft.",@decl,1,[1],[4],[2],'Kapitel 5: Semantik, Skopus').
ts(21,"Der Affe schläft wahrscheinlich.",@decl,1,[2],[7],[7],'Kapitel 5: Semantik, Skopus').
ts(22,"Jeder Affe glaubt, dass ein Einhorn schläft.",@decl,1,[3],[36],[7],'Kapitel 5: Semantik, Skopus').
ts(23,"Aicke schläft.",@decl,1,[1],[4],[2],'Kapitel 5: Semantik, Skopus').
ts(24,"Er schläft.",@decl,1,[1],[4],[3],'Kapitel 5: Semantik, Skopus').

ts(25,"Aicke kennt Conny.",@decl,2,[1,1],[10,10],[2,2],'Kapitel 5: Semantik, Skopus').
ts(26,"Der Affe kennt das Kind.",@decl,1,[1],[10],[2],'Kapitel 5: Semantik, Skopus').
ts(27,"Der Affe kennt ein Kind.",@decl,1,[1],[10],[2],'Kapitel 5: Semantik, Skopus').
ts(28,"Jeder Affe kennt jedes Kind.",@decl,1,[1],[10],[2],'Kapitel 5: Semantik, Skopus').
ts(29,"Ein Kind kennt einen Mann.",@decl,1,[1],[10],[2],'Kapitel 5: Semantik, Skopus').
ts(30,"Jeder Affe kennt ein Kind.",@decl,1,[2],[10],[2],'Kapitel 5: Semantik, Skopus').
ts(31,"Eine Tochter eines Mitarbeiters kennt einen Affen.",@decl,1,[1],[20],[4],'Kapitel 5: Semantik, Skopus').

% Unterspezifikation des Linkings für Satzargument und NP-Argument
ts(32,"Dass der Affe lacht, fetzt.",@decl,1,[1],[6],[1],'Kapitel 5: Semantik, Skopus').
ts(33,"Der Affe fetzt.",@decl,1,[1],[1],[1],'Kapitel 5: Semantik, Skopus').

ts(34,"das Eis der Speisekammer in",@root,0,[],[],[],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(35,"dass das Kind dem Affen den Stock gibt",@root,1,[],[18],[18],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(36,"dass das Kind den Stock dem Affen gibt",@root,1,[],[18],[18],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(37,"Schläft er?",@interrog,1,[1],[6],[2],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(38,"Lacht das Kind oft?",@interrog,1,[1],[11],[11],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(39,"Lacht das Kind oft nicht?",@interrog,1,[2],[20],[16],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(40,"Lacht das Kind nicht oft?",@interrog,1,[2],[20],[16],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(41,"Kennt ein Kind den Roman?",@interrog,1,[1],[14],[4],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(42,"Kennt den Roman ein Kind?",@interrog,1,[1],[14],[4],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(43,"Aicke schläft schläft.",@decl,0,[],[],[],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(44,"Den Roman kennt und schläft er",@root,0,[],[],[],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(45,"Kennt und liebt das Kind den Roman?",@interrog,1,[1],[14],[4],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(46,"Kennt und liebt den Roman das Kind?",@interrog,1,[1],[14],[4],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(47,"Kennt sie den Film und den Roman?",@interrog,1,[1],[14],[4],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
% Grammatiken mit zyklischer Spur lassen Folgendes zu:
% Koordination eines Verbletztverbs als Verbspur mit [den Stock _]
% Valenz der beiden Konjunkte muss gleich sein. Verb muss lexikalisch sein, weil sonst DSL zu none werden würde.
ts(48,"Kennt der Affe lacht und den Stock?",@interrog,0,[],[],[],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
% parallel
ts(49,"Gibt der Affe lacht und dem Kind den Stock?",@interrog,0,[],[],[],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').

% Spielt das Kind [spielt und lacht]. mit [spielt und lacht] statt Spur.
ts(50,"Spielt das Kind spielt und lacht",@root,0,[],[],[],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').

% 12.10.2026
% Generation: 3432.569 s CPU time.
% Chart: 19876 edges (4790 active, 15086 inactive).
ts(51,"dass das Kind dem Affen den Stock morgen gibt",@root,1,[],[72],[72],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(52,"dass das Kind dem Affen morgen den Stock gibt",@root,1,[],[72],[72],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(53,"dass das Kind morgen dem Affen den Stock gibt",@root,1,[],[72],[72],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(54,"dass morgen das Kind dem Affen den Stock gibt",@root,1,[],[72],[72],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(55,"Mann der",@root,0,[],[],[],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(56,"der Speisekammer in",@root,0,[],[],[],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(57,"das Kind kluge",@root,0,[],[],[],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(58,"die in der Speisekammer Wurst",@root,0,[],[],[],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(59,"dass Aicke den Stock gibt ihm",@root,0,[],[],[],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(60,"dass das Kind den Roman",@root,0,[],[],[],'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').

ts(61,"Den Roman kennt er.",@decl,1,[1],[10],[2],'Kapitel 9: Vorfeldbesetzung').
ts(62,"Er lacht oft.",@decl,1,[1],[7],[7],'Kapitel 9: Vorfeldbesetzung').
ts(63,"Oft lacht er.",@decl,1,[1],[7],[7],'Kapitel 9: Vorfeldbesetzung').
ts(64,"Oft lacht er nicht.",@decl,2,[1,1],[14,14],[10,10],'Kapitel 9: Vorfeldbesetzung').

% 
% Generated phrases: 191.
% Generation: 2007.529 s CPU time.
% Chart: 95476 edges (21599 active, 73877 inactive).

ts(65,"Oft gibt er nicht dem Affen den Stock.",@decl,2,[4,4],[462,462],[191,191],'Kapitel 9: Vorfeldbesetzung').
% Vorfeld kann nur einmal besetzt werden
ts(66,"Er den Stock gibt dem Affen.",@decl,0,[],[],[],'Kapitel 9: Vorfeldbesetzung').
% Nur eine Lesart: [den Stock _i und lacht] muss ausgeschlossen werden.
ts(67,"Der Affe nimmt den Stock und lacht.",@decl,1,[1],[5],[4],'Kapitel 9: Vorfeldbesetzung').
% Satztyp:
ts(68,"Ein Affe nimmt einen Stock und das Kind lacht.",@decl,1,[1],[42],[42],'Kapitel 9: Vorfeldbesetzung').
% Klaus ist ein Idiot und warum merkt das außer mir niemand?

ts(69,"Ein Affe nimmt einen Stock und lacht das Kind",@root,0,[],[],[],'Kapitel 9: Vorfeldbesetzung').


% Extraktion ist nicht Across-the-board (ATB)
ts(70,"Den Roman glaubt Aicke, dass er kennt und liebt.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
% Extraktion ist ATB
ts(71,"Den Roman glaubt Aicke, dass er kennt und dass er liebt.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
% Argumentspuren in koordinierten Verbletztprojektionen sind ausgeschlossen, alle Sätze sind eindeutig.
ts(72,"dass er ihn kennt und liebt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
ts(73,"dass er den Roman kennt und den Mann liebt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
ts(74,"Den Roman kennt er und liebt sie.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
ts(75,"Ihn kennt und liebt er.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
ts(76,"Er kennt und liebt den Roman.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
% Reflexiv in Koordination, noch ohne "sich" im Lexikon. Beim Einbau prüfen:
% Der Generatorfilter für tote Konjunkte (setup.pl, generator_conjunct_index_path)
% nimmt an, dass geteilte Argumente nur über eigene EPs realisiert werden.
% Erwartet: genau die Abfolgen mit geteiltem Subjekt "er" außerhalb der Konjunkte.
%ts(77,"Er kennt sich und lacht.",@decl,1,_,_Generated,_,'Kapitel 9: Koordination + Reflexiv').

%ts(78,"Arbeitet und lacht er?",@interrog,1,[],_Generated,'Kapitel 9: Vorfeldbesetzung').
% Darf nur eine Lesart haben. siehe syntax.pl
%ts(79,"Er arbeitet und lacht.",@interrog,1,[],_Generated,'Kapitel 9: Vorfeldbesetzung').
%ts(80,"Er arbeitet oft und lacht nicht.",@interrog,1,[],_Generated,'Kapitel 9: Vorfeldbesetzung').

ts(81,"Der Affe, der schläft, kennt das Kind.",@decl,1,[1],[30],[30],'Kapitel 10: Relativsätze').
ts(82,"die Speisekammer, in der er schläft",@root,1,[],[4],[4],'Kapitel 10: Relativsätze').
% Relativsatz als Prämodifier
ts(83,"der, der schläft, Affe",@root,0,[],[],[],'Kapitel 10: Relativsätze').
% Relativphrase nach dem finiten Satz
ts(84,"Der Affe, schläft der, kennt das Kind.",@decl,0,[],[],[],'Kapitel 10: Relativsätze').
% komplexe Relativphrase mit Relativwort in der postnominalen PP.
ts(85,"die Speisekammer, der Affe in der schläft",@root,0,[],[],[],'Kapitel 10: Relativsätze').
ts(86,"Ein Affe, dessen Kind schläft, lacht.",@decl,1,[1],[8],[8],'Kapitel 10: Relativsätze').
% Wenn REL nicht nach oben gereicht wird, kann "der Affe" einfach als Relativphrase verwendet werden.
ts(87,"Der Affe, der Affe schläft, lacht",@root,0,[],[],[],'Kapitel 10: Relativsätze').
% Relativsatz mit Verbspur statt mit overtem Verb
ts(88,"Der Affe, der den Stock, lacht",@root,0,[],[],[],'Kapitel 10: Relativsätze').
ts(89,"Der Affe, dessen Stock und dessen Roman ich kenne, schläft.",@decl,1,[1],[8],[8],'Kapitel 10: Relativsätze').
ts(90,"Der Affe, von dessen Kind er ein Bild malt, lacht.",@decl,1,[1],[16],[16],'Kapitel 10: Relativsätze').

ts(91,"Der Affe, ein Bild von dessen Kind er malt, lacht.",@root,0,[],[],[],'Kapitel 10: Relativsätze').
ts(92,"Der Affe, ein Bild dessen Kindes er malt, lacht.",@root,0,[],[],[],'Kapitel 10: Relativsätze').
ts(93,"Der Affe, dessen Kind er ein Bild von malt, lacht.",@root,0,[],[],[],'Kapitel 10: Relativsätze').
ts(94,"Der Affe, dessen Kindes er ein Bild malt, lacht.",@root,0,[],[],[],'Kapitel 10: Relativsätze').


ts(95,"Ich schlafe.",@decl,1,[1],[7],[5],'Kapitel 12: Kongruenz').
ts(96,"Du schläfst.",@decl,1,[1],[4],[3],'Kapitel 12: Kongruenz').
% Ist schon oben bei 24 dabei.
%ts(97,"Er schläft.",@decl,1,[1],_Generated,'Kapitel 12: Kongruenz').
ts(98,"Er schläfst.",@decl,0,[],[],[],'Kapitel 12: Kongruenz').
ts(99,"die Männern",@root,0,[],[],[],'Kapitel 12: Kongruenz').

ts(100,"der kluge  Mann",  @root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(101,"des klugen Mannes",@root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(102,"dem klugen Mann",  @root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(103,"den klugen Mann",  @root,1,[],[4],[4],'Kapitel 12: Kongruenz').

ts(104,"die klugen Männer", @root,1,[],[3],[3],'Kapitel 12: Kongruenz').
ts(105,"der klugen Männer", @root,1,[],[3],[3],'Kapitel 12: Kongruenz').
ts(106,"den klugen Männern",@root,1,[],[3],[3],'Kapitel 12: Kongruenz').

ts(107,"das kluge  Kind",  @root,1,[],[3],[3],'Kapitel 12: Kongruenz').
ts(108,"des klugen Kindes",@root,1,[],[3],[3],'Kapitel 12: Kongruenz').
ts(109,"dem klugen Kind",  @root,1,[],[3],[3],'Kapitel 12: Kongruenz').

ts(110,"die klugen Kinder", @root,1,[],[3],[3],'Kapitel 12: Kongruenz').
ts(111,"der klugen Kinder", @root,1,[],[3],[3],'Kapitel 12: Kongruenz').
ts(112,"den klugen Kindern",@root,1,[],[3],[3],'Kapitel 12: Kongruenz').

ts(113,"die kluge  Frau",@root,1,[],[2],[2],'Kapitel 12: Kongruenz').
ts(114,"der klugen Frau",@root,1,[],[2],[2],'Kapitel 12: Kongruenz').

ts(115,"die klugen Frauen",@root,1,[],[3],[3],'Kapitel 12: Kongruenz').
ts(116,"der klugen Frauen",@root,1,[],[3],[3],'Kapitel 12: Kongruenz').
ts(117,"den klugen Frauen",@root,1,[],[3],[3],'Kapitel 12: Kongruenz').

ts(118,"ein   kluger Mann",  @root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(119,"eines klugen Mannes",@root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(120,"einem klugen Mann",  @root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(121,"einen klugen Mann",  @root,1,[],[4],[4],'Kapitel 12: Kongruenz').

ts(122,"ein   kluges Kind",  @root,1,[],[3],[3],'Kapitel 12: Kongruenz').
ts(123,"eines klugen Kindes",@root,1,[],[3],[3],'Kapitel 12: Kongruenz').
ts(124,"einem klugen Kind",  @root,1,[],[3],[3],'Kapitel 12: Kongruenz').

ts(125,"eine  kluge  Frau",@root,1,[],[2],[2],'Kapitel 12: Kongruenz').
ts(126,"einer klugen Frau",@root,1,[],[2],[2],'Kapitel 12: Kongruenz').

ts(127,"seine  kluge  Frau",@root,1,[],[2],[2],'Kapitel 12: Kongruenz').
ts(128,"seiner klugen Frau",@root,1,[],[2],[2],'Kapitel 12: Kongruenz').

ts(129,"sein   kluger Mann",  @root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(130,"seines klugen Mannes",@root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(131,"seinem klugen Mann",  @root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(132,"seinen klugen Mann",  @root,1,[],[4],[4],'Kapitel 12: Kongruenz').

ts(133,"sein   kluges Kind",  @root,1,[],[3],[3],'Kapitel 12: Kongruenz').
ts(134,"seines klugen Kindes",@root,1,[],[3],[3],'Kapitel 12: Kongruenz').
ts(135,"seinem klugen Kind",  @root,1,[],[3],[3],'Kapitel 12: Kongruenz').

ts(136,"ein   kluger Beamter",@root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(137,"eines klugen Beamten",@root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(138,"einem klugen Beamten",@root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(139,"einen klugen Beamten",@root,1,[],[4],[4],'Kapitel 12: Kongruenz').

ts(140,"eine  kluge  Beamte", @root,1,[],[2],[2],'Kapitel 12: Kongruenz').
ts(141,"einer klugen Beamten",@root,1,[],[2],[2],'Kapitel 12: Kongruenz').

ts(142,"der kluge  Beamte", @root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(143,"des klugen Beamten",@root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(144,"dem klugen Beamten",@root,1,[],[4],[4],'Kapitel 12: Kongruenz').
ts(145,"den klugen Beamten",@root,2,[],[3,4],[3,4],'Kapitel 12: Kongruenz').

ts(146,"die kluge  Beamte", @root,1,[],[2],[2],'Kapitel 12: Kongruenz').
ts(147,"der klugen Beamten",@root,2,[],[3,2],[3,2],'Kapitel 12: Kongruenz').

ts(148,"Die kleinen Kinder schlafen.",@decl,1,[1],[7],[5],'Kapitel 12: Kongruenz').
ts(149,"Kleine Kinder schlafen.",@decl,1,[1],[7],[5],'Kapitel 12: Kongruenz').
ts(150,"Die kleine Kinder schlafen.",@decl,0,[],[],[],'Kapitel 12: Kongruenz').
ts(151,"Kleinen Kinder schlafen.",@decl,0,[],[],[],'Kapitel 12: Kongruenz').

% Kongruenz bei nominalem Argument von fetzen.
ts(152,"Ich fetze.",@decl,1,[1],[1],[1],'Kapitel 12: Kongruenz').
ts(153,"Du  fetzt.",@decl,1,[1],[1],[1],'Kapitel 12: Kongruenz').

% Koordinierte Subjekte verlangen den Plural.
ts(154,"Schlafen der Affe und das Kind?",@interrog,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(155,"Jede Frau und jeder Mann kennen ein Buch.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').

%t(125,"Er arbeitet der ganze Tag.", @decl,0,'Kapitel 13: Kasus').
%t(126,"weil der ganze Tag gearbeitet wurde."@decl,0,'Kapitel 13: Kasus').

ts(156,"Dass Aicke lacht, freut mich.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 13: Kasus').
ts(157,"Dass Aicke lacht, freut er.",@decl,0,[],_Generated,_GeneratedSoft,'Kapitel 13: Kasus').
ts(158,"Dass Aicke lacht, hat mich gefreut.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 13: Kasus').
ts(159,"Dass Aicke lacht, wird mich freuen.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 13: Kasus').
% Die CP ist das Subjekt und darf nicht zusammen mit dem Infinitiv im Vorfeld stehen.
ts(160,"Dass Aicke lacht, freuen werde ich.",@decl,0,[],_Generated,_GeneratedSoft,'Kapitel 13: Kasus').
ts(161,"Dass Aicke lacht, freuen wird mich.",@decl,0,[],_Generated,_GeneratedSoft,'Kapitel 13: Kasus').



% Verbalkomplexe
% Wenn man die Modalverben als einstellige Kontrollverben statt als Anhebungsverben
% analysiert, bekommt man weniger Passivvarianten bei der Generiereung.
% Es gibt allerdings auch die Anhebungsvarainten: "Das will bewiesen werden." "Es kann regnen."
% Vielleicht so wie bei den Lesarten der modalen Infinitive über Kollokationsimplikationen regeln.
% 07.11.2026
ts(162,"dass er lachen wird",@root,1,[],[2],[2],'Kapitel 14: Verbalkomplex').
ts(163,"dass lachen er wird",@root,0,[],[],[],'Kapitel 14: Verbalkomplex').
ts(164,"dass er den Aufsatz lesen wird",@root,1,[],[4],[4],'Kapitel 14: Verbalkomplex').
ts(165,"dass lesen er den Aufsatz wird",@root,0,[],[],[],'Kapitel 14: Verbalkomplex').
ts(166,"dass er lesen den Aufsatz wird",@root,0,[],[],[],'Kapitel 14: Verbalkomplex').
ts(167,"Er wird den Aufsatz lesen dürfen.",@decl,1,[1],[22],[16],'Kapitel 14: Verbalkomplex').
ts(168,"Er wird lachen können wollen.",@decl,1,[1],[4],[4],'Kapitel 14: Verbalkomplex').

% Partial Verb Phrase Fronting
ts(169,"Lachen muss er.",@decl,1,[1],[17],[8],'Kapitel 14: Verbalkomplex + PVP').

ts(170,"Dem Kind erzählen muss er das Märchen.",  @decl,1,[1],[174],[174],'Kapitel 14: Verbalkomplex + PVP').
ts(171,"Ein Märchen erzählen muss er dem Kind.",  @decl,1,[1],[174],[174],'Kapitel 14: Verbalkomplex + PVP').

% 30 Minuten 21.10.2026 Chart: 10491 edges (2963 active, 7528 inactive).
% mit modalen Infinitiven.
ts(172,"Ein Märchen erzählen wird er ihm müssen.",@decl,1,[1],[192],[86],'Kapitel 14: Verbalkomplex + PVP').
ts(173,"Müssen wird er ihm ein Märchen erzählen.",@decl,0,[],[],[],'Kapitel 14: Verbalkomplex + PVP').

% Oberfeldumstellung z.T. mit Ersatzinfinitiv
ts(174,"dass Aicke den Roman wird lesen dürfen",@root,1,[],[8],[8],'Kapitel 14: Verbalkomplex + PVP').
ts(175,"dass Aicke den Roman lesen dürfen wird",@root,1,[],[8],[8],'Kapitel 14: Verbalkomplex + PVP').

% dass der Roman von Aicke hat gelesen werden dürfen scheint zu gehen. Das muss dann aber raising sein.
ts(176,"dass Aicke den Roman hat lesen dürfen",@root,1,[],[4],[4],'Kapitel 14: Verbalkomplex + PVP').
ts(177,"dass Aicke den Roman lesen dürfen hat",@root,0,[],[],[],'Kapitel 14: Verbalkomplex + PVP').
ts(178,"dass Aicke den Roman hat lesen gedurft",@root,0,[],[],[],'Kapitel 14: Verbalkomplex + PVP').

ts(179,"dass Aicke den Roman wird haben lesen dürfen",@root,1,[],[4],[4],'Kapitel 14: Verbalkomplex + PVP').

% Einbettung von geschlafen werden unter wollen.
ts(180,"Aicke wird haben schlafen wollen.",@decl,1,[1],[3],[3],'Kapitel 14: Verbalkomplex + Oberfeldumstellung').

ts(181,"Schlafen wollen wird Aicke haben.",@decl,1,[1],[3],[3],'Kapitel 14: Verbalkomplex + Oberfeldumstellung').

% Das hat zwei Lesarten, wenn man eine FLIP+-Spur erlaubt. Dann kann wird vor der Extraktionsspur stehen.
ts(182,"Einen Aufsatz lesen müssen, glaubt er, dass Aicke wird.",@decl,1,[4],[348],[93],'Kapitel 14: Verbalkomplex + Oberfeldumstellung').

% scheinbar mehrfache Vorfeldbesetzung uncomment loding :- ['mehrfache-vorfeldbesetzung']. in theory.pl
% t(143,"Der Frau das Buch gibt er nicht.",@decl,1,'Kapitel 14: Merhfache Vorfeldbesetzung').
% t(144,"Der Frau den Aufsatz will er geben.",@decl,1,'Kapitel 14: Merhfache Vorfeldbesetzung').
% t(145,"Der Frau der Aufsatz gibt er.",@root,0,'Kapitel 14: Merhfache Vorfeldbesetzung').
% t(146,"Der Frau der Aufsatz will er geben.",@root,0,'Kapitel 14: Merhfache Vorfeldbesetzung').

ts(183,"dass er ihn zu lesen scheint",@root,1,[],[4],[4],'Kapitel 15: Anhebung und Kontrolle').
ts(184,"dass ihm zu grauen scheint",@root,1,[],[1],[1],'Kapitel 15: Anhebung und Kontrolle').

% Phasenverben brauchen kein Subjekt.
ts(185,"dass ihm zu grauen beginnt",@root,1,[],[1],[1],'Kapitel 15: Anhebung und Kontrolle').
ts(186,"dass es zu regnen beginnt",@root,1,[],[2],[1],'Kapitel 15: Anhebung und Kontrolle').


% inkohärente Konstruktion
% Leider sind hier auch Passiveinbettungen möglich, weil Phasenverben kein Subjekt brauchen.
% weil es zu regnen beginnt / weil ihm vor der Prüfung zu grauen beginnt
% Damit kommt dann Folgendes raus:
%
% dass der aufsatz von dem mann gelesen zu werden beginnt
%
ts(187,"dass den Aufsatz zu lesen der Mann beginnt",@root,1,[],[6],[6],'Kapitel 15: Anhebung und Kontrolle').
ts(188,"dass den Aufsatz zu lesen der Mann versuchte",@root,1,[],[7],[7],'Kapitel 15: Anhebung und Kontrolle').
ts(189,"dass den Aufsatz zu lesen der Mann dem Affen versprach",@root,1,[],[30],[12],'Kapitel 15: Anhebung und Kontrolle').
ts(190,"dass den Aufsatz zu lesen der Mann den Affen zwingt",@root,1,[],[20],[17],'Kapitel 15: Anhebung und Kontrolle').




% nur eine Lesart
ts(191,"dass der Mann den Aufsatz zu lesen beginnt",@root,1,[],[6],[6],'Kapitel 15: Anhebung und Kontrolle').
ts(192,"dass der Mann den Aufsatz zu lesen morgen beginnt",@root,1,[],[20],[20],'Kapitel 15: Anhebung und Kontrolle').

% Leider auch mit Passiv: Er sieht von dem Affen geschalfen werden. Wenn man sehen ohne Subjekt zulässt:
% Er sieht ihm schlecht werden.
% Dann kann man unpersönliches Passiv unter sehen nicht ausschließen.
% Er sieht das Buch gelesen werden.
ts(193,"Er sieht den Affen schlafen.",@decl,1,[1],[12],[12],'Kapitel 15: Anhebung und Kontrolle').
ts(194,"Er versucht, den Aufsatz zu lesen.",@decl,1,[1],[24],[18],'Kapitel 15: Anhebung und Kontrolle').
ts(195,"Er verspricht ihm, den Aufsatz zu lesen.",@decl,1,[1],[76],[47],'Kapitel 15: Anhebung und Kontrolle').
ts(196,"Er zwingt ihn, den Aufsatz zu lesen.",@decl,1,[1],[76],[43],'Kapitel 15: Anhebung und Kontrolle').
ts(197,"dass ihn der Mann zu lesen versucht",@root,1,[],[7],[7],'Kapitel 15: Anhebung und Kontrolle').
ts(198,"dass ihn zu lesen der Mann versucht",@root,1,[],[7],[7],'Kapitel 15: Anhebung und Kontrolle').
ts(199,"dass er ihn den Aufsatz lesen sah",@root,1,[],[12],[6],'Kapitel 15: Anhebung und Kontrolle').

ts(200,"Zu lachen beginnt er.",@decl,1,[1],[6],[6],'Kapitel 15: Anhebung und Kontrolle').
ts(201,"Den Aufsatz zu lesen beginnt er.",@decl,1,[1],[19],[17],'Kapitel 15: Anhebung und Kontrolle').

% es-expl < XP
ts(202,"dass zu regnen es beginnt",@root,0,[],[],[],'Kapitel 15: Anhebung und Kontrolle').
ts(203,"dass er es regnen sieht",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
% Das Objekt von kennen ist referentiell, also nur eine Lesart
ts(204,"dass es er kennt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').



% Langer Satz
% der mann, der den affen, der lacht, kennt, gibt der tochter eines mitarbeiters ein Buch, das jeder mitarbeiter einer frau, die den roman lesen wird, geben wird.

ts(205,"Der Affe wurde gemalt.",@decl,1,[1],[13],[13],'Kapitel 16: Passiv').
ts(206,"Der Affe wurde von dem Kind gemalt.",@decl,1,[1],[10],[10],'Kapitel 16: Passiv').
ts(207,"Der Affe ist von dem Kind gemalt worden.",@decl,1,[1],[13],[19],'Kapitel 16: Passiv').
ts(208,"Der Affe hat von dem Kind gemalt worden.",@root,0,[],[],[],'Kapitel 16: Passiv').
ts(209,"Mir wird geholfen.",@decl,1,[1],[5],[5],'Kapitel 16: Passiv').
ts(210,"Mir wird von der Frau geholfen.",@decl,1,[1],[15],[15],'Kapitel 16: Passiv').
ts(211,"Der Aufsatz wird mir geschenkt.",@decl,1,[1],[67],[67],'Kapitel 16: Passiv').
ts(212,"Der Aufsatz wird mir von ihm geschenkt.",@decl,1,[1],[48],[48],'Kapitel 16: Passiv').
ts(213,"Er wird geschlafen.",@root,0,[],[],[],'Kapitel 16: Passiv').
ts(214,"Mich wird geholfen.",@root,0,[],[],[],'Kapitel 16: Passiv').
ts(215,"Dir wirst geholfen.",@root,0,[],[],[],'Kapitel 16: Passiv').
ts(216,"Heute wurde geregnet.",@root,0,[],[],[],'Kapitel 16: Passiv').
ts(217,"Wird gearbeitet?",@interrog,1,[1],[8],[8],'Kapitel 16: Passiv').
ts(218,"Wird geregnet?",@interrog,0,[],[],[],'Kapitel 16: Passiv').
ts(219,"Er wurde schlafen.",@decl,0,[],[],[],'Kapitel 16: Passiv').
ts(220,"Wird gestorben gewesen?",@interrog,0,[],[],[],'Kapitel 16: Passiv').
ts(221,"dass der Aufsatz zu lesen gezwungen worden wird.",@decl,0,[],[],[],'Kapitel 16: Passiv').
ts(222,"Mir wird geschlagen.",@decl,0,[],[],[],'Kapitel 16: Passiv + Kasus').
ts(223,"Mir werde geschlagen.",@decl,0,[],[],[],'Kapitel 16: Passiv + Kasus').
ts(224,"Der Frau wird gegraut.",@decl,0,[],[],[],'Kapitel 16: Passiv + subjektloses Prädikat').
ts(225,"Heute wird gegraut.",@decl,0,[],[],[],'Kapitel 16: Passiv + subjektloses Prädikat').
ts(226,"Gelacht wurde.",@decl,1,[1],[5],[5],'Kapitel 16: Passiv + subjektloses Prädikat').
ts(227,"Gearbeitet wird von dem Affen.",@decl,1,[1],[4],[4],'Kapitel 16: Passiv + subjektloses Prädikat').


ts(228,"der geliebte Mann",@root,1,[],[20],[20],'Partizip + Passiv + attributiv').
ts(229,"die von ihrem Mann geliebte Frau",@root,1,[],[6],[6],'Partizip + Passiv + attributiv').
ts(230,"der geschlafene Mann",@root,0,[],[],[],'Partizip + Passiv + attributiv').

ts(231,"der geholfene Mann",@root,0,[],[],[],'Partizip + Passiv + attributiv').
ts(232,"der gegraute Mann",@root,0,[],[],[],'Partizip + Passiv + attributiv + subjektloses Prädikat').
ts(233,"der gestorbene Mann",@root,1,[],[8],[8],'Partizip + Passiv + attributiv + unakkusativ').
ts(234,"der geregnete Mann",@root,0,[],[],[],'Partizip + Passiv + attributiv + Wetterverb').
ts(235,"der ihm gelungene Aufsatz",@root,1,[],[8],[8],'Partizip + Passiv + attributiv + unakkusativ').
ts(236,"der von ihm gestorbene Mann",@root,0,[],[],[],'Partizip + Passiv + attributiv + unakkusativ').
ts(237,"der von ihm ihm gelungene Aufsatz",@root,0,[],[],[],'Partizip + Passiv + attributiv + unakkusativ').

ts(238,"Der arbeitende Mann lacht.",@decl,1,[1],[12],[12],'Partizip + Passiv + attributiv').
ts(239,"der von dem Mann arbeitende Mann",@root,0,[],[],[],'Partizip + Passiv + attributiv').

ts(240,"der das Buch gelesen gehabte Mann",@root,0,[],[],[],'Partizip + Passiv + attributiv').

% Nur dialektal
ts(241,"Der Mann hat das Buch gelesen gehabt.",@root,0,[],[],[],'Partizip + Perfekt').

ts(242,"das das Buch zu lesen gehabte Kind",@root,0,[],[],[],'Partizip + Perfekt').

ts(243,"Der Affe ist gestorben gewesen.",@root,0,[],[],[],'Partizip + Perfekt').
ts(244,"der gestorben gewesene Affe",@root,0,[],[],[],'Partizip + Perfekt').

ts(245,"Der Affe hat geschlafen gehabt",@root,0,[],[],[],'Partizip + Perfekt').

ts(246,"der das Buch gelesen gehabte Affe",@root,0,[],[],[],'Partizip + Perfekt').

ts(247,"Das den Roman zu lesen den Mann zu zwingen versprechende Kind lacht.",@decl,1,[1],[48],[8],'Partizip + Perfekt').

% Hierfür muss die Lexikonregel für die Partizipbildung so gemacht werden, dass auch NP[str], die
% nicht vorn stehen, als Subjekt fungieren können, denn der Dativ von versprechen steht vor dem Akkusativ von "lesen".

%ts(248,"Der von mir dem Mann zu lesen versprochene Aufsatz fetzt.",@decl,1,[1],_Gen,'Partizip + Perfekt').

ts(249,"Er bekommt den Aufsatz zu lesen versprochen.",@decl,1,[1],[138],[_G83],'Partizip + Perfekt').

% optional kohärent Ausschluss unechter Mehrdeutigkeiten
ts(250,"Von ihm wurde zu lachen versucht.",@decl,1,[1],[8],[5],'Passiv + optionale Kohärenz').



ts(251,"dass er dem Mann haben wird",@root,0,[],[],[],'Partizip + Passiv + attributiv + unakkusativ').
ts(252,"Der Affe lässt den Mann den Kran reparieren.",@decl,1,[1],[40],[36],'Kapitel 16: Passiv + lassen-Passiv').
ts(253,"Der Affe lässt den Kran reparieren.",@decl,1,[1],[23],[23],'Kapitel 16: Passiv + lassen-Passiv').
ts(254,"Der Affe lässt den Kran von einem Mann reparieren.",@decl,1,[1],[18],[18],'Kapitel 16: Passiv + lassen-Passiv').
ts(255,"Der Affe lässt dem Mann helfen.",@decl,1,[1],[5],[5],'Kapitel 16: Passiv + lassen-Passiv').
ts(256,"Der Affe lässt arbeiten.",@decl,1,[1],[7],[7],'Kapitel 16: Passiv + lassen-Passiv').
ts(257,"Er lässt von ihm dem Mann gelingen.",@decl,0,[],[],[],'Kapitel 16: Passiv + lassen-Passiv').
ts(258,"Er lässt sterben.",@decl,0,[],[],[],'Kapitel 16: Passiv + lassen-Passiv').
ts(259,"Er lässt von ihm sterben.",@decl,0,[],[],[],'Kapitel 16: Passiv + lassen-Passiv').
ts(260,"Der Affe bekommt den Aufsatz geschenkt.",@decl,1,[1],[67],[67],'Kapitel 16: Passiv + bekommen-Passiv').
ts(261,"Der Affe bekommt von mir den Aufsatz geschenkt.",@decl,1,[1],[54],[54],'Kapitel 16: Passiv + bekommen-Passiv').
ts(262,"Der Affe hat den Aufsatz geschenkt bekommen.",@decl,1,[1],[109],[139],'Kapitel 16: Passiv + bekommen-Passiv').
ts(263,"Der Affe wird den Aufsatz geschenkt bekommen haben.",@decl,1,[1],[166],[57],'Kapitel 16: Passiv + bekommen-Passiv').
ts(264,"Das Buch ist ihm geschenkt bekommen worden.",@decl,0,[],[],[],'Kapitel 16: Passiv + bekommen-Passiv').
ts(265,"Das Buch ist er geschenkt bekommen worden.",@decl,0,[],[],[],'Kapitel 16: Passiv + bekommen-Passiv').
ts(266,"Das Buch wird geschenkt bekommen.",@decl,0,[],[],[],'Kapitel 16: Passiv + bekommen-Passiv').
ts(267,"Er ist das Buch geschenkt bekommen.",@decl,0,[],[],[],'Kapitel 16: Passiv + bekommen-Passiv').
ts(268,"Du bekommst gelungen.",@decl,0,[],[],[],'Kapitel 16: Passiv + bekommen-Passiv').
ts(269,"Du bekommst von ihm gelungen.",@decl,0,[],[],[],'Kapitel 16: Passiv + bekommen-Passiv').
ts(270,"Er bekommt ein Buch geschenkt bekommen.",@decl,0,[],[],[],'Kapitel 16: Passiv + bekommen-Passiv').
ts(271,"dass widersprochen bekam",@root,0,[],[],[],'Kapitel 16: Passiv + bekommen-Passiv').

% Eroms: bekommen-Passiv mit geben ist schlecht, weil man gleich bekommen nehmen kann.
%
% * Er bekam den Aufsatz von mir gegeben.
%   Er bekam den Aufsatz von mir.
%
ts(272,"dass der Mann den Aufsatz gegeben bekam",@root,0,[],[],[],'Kapitel 16: Passiv + bekommen-Passiv').

ts(273,"Er ist geschlagen.",@decl,1,[1],[11],[9],'Kapitel 16: Passiv + Zustandspassiv').
ts(274,"Ist genug gearbeitet?",@interrog,1,[1],[10],[10],'Kapitel 16: Passiv + Zustandspassiv').
ts(275,"Dem Mann ist geholfen.",@decl,1,[1],[3],[3],'Kapitel 16: Passiv + Zustandspassiv').
ts(276,"Der Kran wird repariert sein.",@decl,1,[1],[15],[15],'Kapitel 16: Passiv + Zustandspassiv').
ts(277,"Der Kran ist repariert gewesen.",@decl,1,[1],[19],[19],'Kapitel 16: Passiv + Zustandspassiv').
ts(278,"Ist heute geregnet?",@interrog,0,[],[],[],'Kapitel 16: Passiv + Zustandspassiv').
ts(279,"Ich bin geholfen.",@decl,0,[],[],[],'Kapitel 16: Passiv + Zustandspassiv').
ts(280,"Der Kran hat repariert zu sein.",@decl,1,[1],[15],[15],'Kapitel 16: Passiv + Zustandspassiv + modaler Infinitiv').
ts(281,"dass der Kran zu reparieren versucht wurde",@root,1,[],[9],[9],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus').
ts(282,"Zu reparieren versucht wurde der Kran.",@decl,1,[1],[31],[22],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus').
ts(283,"Den Kran zu reparieren wurde versucht.",@decl,1,[1],[31],[22],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus').
ts(284,"dass den Kran zu reparieren versucht wurde",@root,1,[],[9],[9],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus').
ts(285,"Der Kran wurde zu reparieren versucht.",@decl,1,[1],[31],[22],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus').
ts(286,"Den Kran wurde zu reparieren versucht.",@decl,1,[1],[31],[22],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus').
ts(287,"Ist der Kran zu reparieren versucht worden?",@interrog,1,[1],[45],[37],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus').
ts(288,"Ein Aufsatz wurde ihm zu lesen erlaubt.",@decl,1,[1],[90],[56],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus').
ts(289,"Zu reparieren versucht wurde der Kran.",@decl,1,[1],[31],[24],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus + PVP').
ts(290,"Zu reparieren versucht wurde den Kran.",@decl,0,[],[],[],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus + PVP').
ts(291,"Der Aufsatz gelesen wurde in der Speisekammer.",@decl,1,[1],[29],[13],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus + PVP').
ts(292,"Den Aufsatz gelesen hat er.",@decl,1,[1],[13],[19],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus + PVP').
ts(293,"Den Aufsatz gelesen wurde.",@decl,0,[],[],[],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus + PVP').
ts(294,"Der Aufsatz gelesen hat er.",@decl,0,[],[],[],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kasus + PVP').
ts(295,"Die Aufsätze gelesen wurden in der Speisekammer.",@decl,1,[1],[29],[13],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kongruenz + PVP').
ts(296,"Die Aufsätze gelesen wurde.",@decl,0,[],[],[],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kongruenz + PVP').
ts(297,"Den Aufsatz lesen sieht er ihn müssen.",@decl,1,[1],[104],[_G124],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kongruenz + PVP').
ts(298,"Der Aufsatz lesen sieht er ihn müssen.",@decl,0,[],[],[],'Kapitel 16: Passiv + Fernpassiv + Kohärenz + Kongruenz + PVP').
ts(299,"Das Buch ist zu lesen.",@decl,1,[1],[11],[11],'Kapitel 16: modaler Infinitiv + sein').
ts(300,"Dem Mann ist zu helfen.",@decl,1,[1],[3],[3],'Kapitel 16: modaler Infinitiv + sein').
ts(301,"Dem Mann scheint nicht zu helfen zu sein.",@decl,3,[4,4,4],[8,8,8],[5,5,7],'Kapitel 16: modaler Infinitiv + sein').
ts(302,"Die Frau ist ihm zu helfen.",@decl,0,[],[],[],'Kapitel 16: modaler Infinitiv + sein').
ts(303,"Die Frau ist das Buch zu lesen.",@decl,0,[],[],[],'Kapitel 16: modaler Infinitiv + sein').

% Wenn die Bedeutung für modales Sein vom Verb abhängt, dann muss das auch für das Partizip so sein.
% Aicke kennt den Aufsatz, der zu lesen ist.
ts(304,"Aicke kennt den zu lesenden Aufsatz.",@decl,1,[1],[40],[40],'Kapitel 16: modaler Infinitiv + attributiv').
ts(305,"Aicke kennt den von ihm zu lesenden Aufsatz.",@decl,1,[1],[20],[20],'Kapitel 16: modaler Infinitiv + attributiv').
ts(306,"der das Buch zu lesende Mann",@root,0,[],[],[],'Kapitel 16: modaler Infinitiv + attributiv').
ts(307,"der zu lesen zu habende Roman",@root,0,[],[],[],'Kapitel 16: modaler Infinitiv + attributiv').
ts(308,"der erzählt zu bekommende Roman",@root,0,[],[],[],'Kapitel 16: modaler Infinitiv + attributiv').
ts(309,"Der den Aufsatz lesende Affe lacht.",@decl,1,[1],[12],[12],'Kapitel 16: modaler Infinitiv + attributiv').
ts(310,"Der den Aufsatz lesen wollende Affe lacht.",@decl,1,[1],[12],[12],'Kapitel 16: modaler Infinitiv + attributiv').
ts(311,"Er hat den Aufsatz zu lesen.",@decl,1,[1],[24],[24],'Kapitel 16: modaler Infinitiv + haben').
ts(312,"Der Mann hat ihm zu helfen.",@decl,1,[1],[46],[36],'Kapitel 16: modaler Infinitiv + haben').
ts(313,"Der Frau hat zu helfen.",@decl,0,[],[],[],'Kapitel 16: modaler Infinitiv + haben').
ts(314,"Dem Mann hat zu grauen.",@decl,1,[1],[3],[3],'Kapitel 16: modaler Infinitiv + haben + subjektloses Prädikat').
ts(315,"Der Aufsatz hat gelesen zu werden.",@decl,1,[1],[31],[31],'Kapitel 16: modaler Infinitiv + haben + Passiv').
ts(316,"Das Buch wird zu lesen gehabt.",@decl,0,[],[],[],'Kapitel 16: modaler Infinitiv + haben + Passiv').
ts(317,"Ihm hat geholfen zu werden.",@decl,1,[1],[13],[13],'Kapitel 16: modaler Infinitiv + haben + Passiv + subjektloses Prädikat').
ts(318,"dass ihm nicht geholfen zu werden ist",@root,0,[],[],[],'Kapitel 16: modaler Infinitiv + haben + Passiv + subjektloses Prädikat').
ts(319,"Dem Mann gelungen wurde nicht.",@decl,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').

% Realisierung der Passiv-von-Phrase im Aktiv. 
ts(320,"Sie versucht, von ihr zu schlafen.",@decl,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').

ts(321,"Aicke scheint von ihm zu schlafen.",@decl,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').

% der zu lesende Aufsatz
ts(322,"der zu lesen seiende Aufsatz",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').


%       1A99/MAR.22425 	wir nicht um einen globalen Konsens über die in dieser Ordnung verbindlich zu 	gelten habenden Grundwerte und Prioritäten herum, dem sich alle Staaten verpflichtet fühlen
%	3 	WPD/ZZZ.01930 	einverstanden, nichts 	auszusetzen habend.
%	4 	M06/JAN.00578 	und geschirrspülenden Robotern ausgestattet, aber wenn all die nichts mehr zu 	tun habenden Bewohner an den Strand vor ihrer Haustür streben ... Christel Heybrock 
ts(323,"die den Aufsatz zu lesen habende Frau",@root,1,[],[8],[8],'Kapitel 16: Passiv + Voranstellung + PVP').

% scheint es nicht im COSMAS zu geben.
% ? der zu diesem Zeitpunkt bereits gestorben gewesene Mann
% * Der Mann ist gestorben gewesen.
% ts(324,"der gestorben gewesene Mann",@root,1,[],[],'Kapitel 16: Passiv + Voranstellung + PVP').

% NON09/APR.17659 	Aus dem Tank eines in der Anton-Scheiblin-Gasse 	abgestellt gewesenen Lkw sind 50 Liter Dieseltreibstoff gestohlen worden.
% SOZ09/APR.04976 	Auch wenn der im Spätherbst 	angekündigt gewesene Lance Armstrong (USA) und der Tour-de-France-Sieger Carlos Sastre (Sp)
ts(325,"die gelesen gewesene Zeitschrift",@root,1,[],[8],[8],'Kapitel 16: Passiv + Voranstellung + PVP').


% gibt es in COSMAS nur einen false positive
ts(326,"der gestorben seiende Mann",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').

% keine Belege in COSMAS
ts(327,"der geschlagen seiende Mann",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').

%	NON09/JUL.04732 	denn das Finale mit den in ekstatischer Copula gefressen werdenden Regenwürmern namens Heinz und Anna durfte einfach nicht der Sc
ts(328,"die gelesen werdende Zeitschrift",@root,1,[],[10],[10],'Kapitel 16: Passiv + Voranstellung + PVP').

ts(329,"das die Zeitschrift lesen werdende Kind",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').

ts(330,"das gelesen wordene Buch",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').



% belegt in COSMAS
% 1 	A00/JUL.47575 	Das verstand der 1914-1918 	gesiegt habende Westen auch 1938 noch nicht.
% 4 	WPD/OOO.03573 	Von ihm gibt es ein Aufsehen 	erregt habendes Werk: "Das Finanzkapital". 
ts(331,"die den Aufsatz gelesen habende Frau",@root,1,[],[6],[6],'Kapitel 16: Passiv + Voranstellung + PVP').




% Passiv-von-Phrase verlangt, dass DA ein Pronomen ist, aber "er" ist kompatibel.
% Finite Verben haben leeres DA. -> Modifikation durch von-PP ist ausgeschlossen.
ts(332,"dass er von dem Mann schläft",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').



% Perfekt mit haben
ts(333,"Das Kind ist gelacht",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').

% gelacht ist. Angezapft ist, aber da ist das Objekt implizit
ts(334,"Gelacht ist.",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').



% von-PP modifiziert Adjektiv
ts(335,"von dem Affen kleinen",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').
ts(336,"kleinen von dem Affen",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').

ts(337,"Er hat gestorben.",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').
ts(338,"Er ist das Buch gelesen.",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').

ts(339,"Des Romans wird gekannt und von dem Kind geliebt",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').

% Extraktion von Adjunkten aus Adjunkten in der NP left-branch condition
ts(340,"Oft schläft der lachende Affe.",@decl,1,[1],[21],[21],'Kapitel 16: Passiv + Voranstellung + PVP').

ts(341,"Der das Buch zu lesen gezwungene Mann lacht.",@decl,1,[1],[44],[43],'Kapitel 16: Passiv + Voranstellung + PVP').
ts(342,"der das Buch zu lesen versprochene Mann",@root,0,[],[],[],'Kapitel 16: Passiv + Voranstellung + PVP').
ts(343,"Der zu lesen versprochene Aufsatz fetzt.",@decl,1,[1],[9],[9],'Kapitel 16: Passiv + Voranstellung + PVP').

ts(344,"geschlafen wird haben werden wollen",@root,0,[],[],[],'Kapitel 16: Passiv + Modelverben').
ts(345,"von Aicke geschlafen wird haben werden wollen",@root,0,[],[],[],'Kapitel 16: Passiv + Modelverben').
ts(346,"Geschlafen werden wollen wird von Aicke haben",@root,0,[],[],[],'Kapitel 16: Passiv + Modelverben').

% Linearisierungsbedingungen mit Spirits
ts(347,"Glaubt, dass Aicke lacht, er?",@root,0,[],[],[],'Kapitel 16: Linearisierungsbedingungen mit Spirits').
ts(348,"Glaubt er, dass Aicke lacht?", @interrog,1,[2],[44],[20],'Kapitel 16: Linearisierungsbedingungen mit Spirits').

ts(349,"dass gefetzt wurde", @root,0,[],[],[],'Kapitel 16: Linearisierungsbedingungen mit Spirits').
ts(350,"Von Aicke gefetzt wurde", @root,0,[],[],[],'Kapitel 16: Linearisierungsbedingungen mit Spirits').

ts(351,"dass gefetzt und gearbeitet wurde", @root,0,[],[],[],'Kapitel 16: Koordination und Passiv').

ts(352,"Wurde gearbeitet und gelacht?", @interrog,1,[1],[42],[42],'Kapitel 16: Koordination und Passiv').


% Von den Kindern wurde getanzt.      Testsatz 417
% Von den Schneeflocken wurde getanzt.

% * dass der Aufsatz gelesen zu werden haben wird
% * dass der aufsatz geschenkt zu bekommen sein wird

% Im Passiv von ditransitiven Verben steht die Dativ-NP am Ende der ARG-ST. Das Subjekt ist die NP mit
% strukturellem Kasus davor. Pluralsubjekte zeigen, dass das Verb wirklich mit dem Subjekt kongruiert.
ts(353,"das ihm geschenkte Buch",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 16: Passiv: Subjekt vor Dativ-NP').
ts(354,"das ihm zu schenkende Buch",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 16: Passiv: Subjekt vor Dativ-NP').
ts(355,"der ihm zu lesen erlaubte Aufsatz",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 16: Passiv: Subjekt vor Dativ-NP').
ts(356,"dass ihm die Aufsätze geschenkt wurden",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 16: Passiv: Subjekt vor Dativ-NP').
ts(357,"dass ihm die Aufsätze geschenkt wurde",@root,0,[],[],[],'Kapitel 16: Passiv: Subjekt vor Dativ-NP').
ts(358,"dass ihm die Aufsätze geschenkt werden müssen",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 16: Passiv: Subjekt vor Dativ-NP').
ts(359,"dass ihm die Aufsätze geschenkt werden muss",@root,0,[],[],[],'Kapitel 16: Passiv: Subjekt vor Dativ-NP').
ts(360,"dass ihm die Aufsätze zu lesen erlaubt wurden",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 16: Passiv: Subjekt vor Dativ-NP').
% Nur inkohärent, die Aufsätze ist Akkusativ:
ts(361,"dass ihm die Aufsätze zu lesen erlaubt wurde",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 16: Passiv: Subjekt vor Dativ-NP').
ts(362,"Er versucht, ihm geschenkt zu werden.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 16: Passiv: Subjekt vor Dativ-NP').


% Die Frau wäre mehrdeutig: vorschlagen bzw. vor (= im Voraus) + schlagen. Einen Roman kann man nicht schlagen.
ts(363,"Aicke schlägt den Roman vor.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').
ts(364,"Er lacht los.",@decl,1,[1],[5],[3],'Kapitel 17: Partikelverben').
ts(365,"Er lacht ihn los.",@decl,0,[],[],[],'Kapitel 17: Partikelverben').
ts(366,"Er lacht ihn an.",@decl,1,[1],[12],[8],'Kapitel 17: Partikelverben').
ts(367,"Er lacht an.",@decl,0,[],[],[],'Kapitel 17: Partikelverben').
ts(368,"Er wird an gelacht.",@decl,0,[],[],[],'Kapitel 17: Partikelverben').
ts(369,"Er wird angelacht.",@decl,1,[1],[15],[9],'Kapitel 17: Partikelverben').
ts(370,"Er versucht, ihn an zu lachen.",@decl,0,[],[],[],'Kapitel 17: Partikelverben').
ts(371,"Er versucht, ihn anzulachen.",@decl,1,[1],[24],[13],'Kapitel 17: Partikelverben').
ts(372,"Er anlacht die Frau.",@decl,0,[],[],[],'Kapitel 17: Partikelverben').
ts(373,"Er loslacht oft.",@decl,0,[],[],[],'Kapitel 17: Partikelverben').

ts(374,"Das loslachende Kind fetzt.",@decl,1,[1],[3],[3],'Kapitel 17: Partikelverben').
ts(375,"Das angelachte  Kind fetzt.",@decl,1,[1],[5],[5],'Kapitel 17: Partikelverben').
ts(376,"Der das Kind anlachende Affe fetzt.",@decl,1,[1],[3],[3],'Kapitel 17: Partikelverben').
ts(377,"Der anzulachende Affe fetzt.",@decl,1,[1],[7],[7],'Kapitel 17: Partikelverben').

% Iteration von Partikeln: vor kann mit ein-, zwei- und dreistelligen Verben kombiniert werden.
ts(378,"dass er vorschläft",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').
ts(379,"dass er vorvorschläft",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').
ts(380,"dass er das Buch vorliest",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').
ts(381,"dass er das Buch vorvorliest",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').
ts(382,"dass er ihm das Buch vorvorschenkt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').
ts(383,"dass das Buch vorvorgelesen wurde",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').
ts(384,"dass er vorvorgeschlafen hat",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').
ts(385,"Er versucht vorvorzuschlafen.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').
ts(386,"der vorschlafende Mann",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').

% Verschiedene Partikeln: los, herum und an verlangen ein Verb mit genau einem Argument, das Partikeln enthalten kann.
ts(387,"dass er vorloslacht",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').
ts(388,"dass er losvorlacht",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').
ts(389,"dass er ihn voranlacht",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').
ts(390,"dass er ihn loslacht",@root,0,[],[],[],'Kapitel 17: Partikelverben').

% Mit einer Partikel ist Verberststellung möglich, mit mehreren nicht, weil die Verbspur nur eine Partikel aufnehmen kann.
ts(391,"Er schläft vor.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 17: Partikelverben').
ts(392,"Er schläft vor vor.",@decl,0,[],[],[],'Kapitel 17: Partikelverben').
ts(393,"Heute lacht er vor los.",@decl,0,[],[],[],'Kapitel 17: Partikelverben').
ts(394,"dass er vor los lacht",@root,0,[],[],[],'Kapitel 17: Partikelverben').




ts(395,"das gelesen habbare Buch",@root,0,[],[],[],'Kapitel 18: Morphologie').
ts(396,"der das Buch gelesen habbare Mann",@root,0,[],[],[],'Kapitel 18: Morphologie').
ts(397,"die an lachbare Frau",@root,0,[],[],[],'Kapitel 18: Morphologie').
ts(398,"die anlachbare Frau",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 18: Morphologie').
ts(399,"die angelachte Frau",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 18: Morphologie').
ts(400,"das lesbare Buch",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 18: Morphologie').
ts(401,"das liestbare Buch",@root,0,[],[],[],'Kapitel 18: Morphologie').
ts(402,"das liest bar e Buch",@root,0,[],[],[],'Kapitel 18: Morphologie').
ts(403,"das Angelache",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 18: Morphologie').
ts(404,"das Gelachean",@root,0,[],[],[],'Kapitel 18: Morphologie').
ts(405,"das An gelache",@root,0,[],[],[],'Kapitel 18: Morphologie').
ts(406,"das gelache An",@root,0,[],[],[],'Kapitel 18: Morphologie').
ts(407,"das Herum gerenne",@root,0,[],[],[],'Kapitel 18: Morphologie').
ts(408,"das Herumgerenne",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 18: Morphologie').
ts(409,"Das dem Kind erzählbare Märchen fetzt.",@decl,1,[],_Generated,_GeneratedSoft,'Kapitel 18: Morphologie').
ts(410,"Er kennt das lesbare Buch.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 18: Morphologie').
ts(411,"der lesbare Mann",@root,0,[],[],[],'Kapitel 18: Morphologie').
ts(412,"das Gelache",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 18: Morphologie').
ts(413,"des Gelaches",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 18: Morphologie').
ts(414,"die Gelache",@root,0,[],[],[],'Kapitel 18: Morphologie').
ts(415,"das Gelese",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 18: Morphologie').
ts(416,"das Vorgeschlafe",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 18: Morphologie').

% Unpersönliches Passiv mit von-PP: Das Agens muss belebt sein (Kaufmann, 1995).
ts(417,"Von den Kindern wurde getanzt.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 16: Passiv').
