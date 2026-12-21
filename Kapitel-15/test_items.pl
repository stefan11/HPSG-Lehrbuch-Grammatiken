% -*- coding: utf-8; mode: trale-prolog -*-

% ts(Nr, Satz, Root, Parses, Skopuslesarten, Generiert, GeneriertSoft, Kommentar).
% Beide Generierungsfelder: erwartete Anzahl pro Parsing-Lesart, z.B. [7] oder [7,7].
% Generiert: Rohgrammatik, ohne gewichtete LP-/Soft-Constraint-Ablehnung.
% GeneriertSoft: Generierung mit gewichteten LP-/Soft-Constraints.
% _Generated, _GeneratedSoft: noch keine genaue Erwartung festgelegt.
% Bei der Umstellung auf ts/8 wurde der bisherige Wert in beide Felder kopiert.

% Beispiele, die Permutationen voneinander sind, muss man nicht erneut testen.
% skip_generator_test([36,52,53,54]).

% Diese Wortform gibt es nicht: Ersatzinfinitiv.
unknown_words([gedurft]).

ts(1,"Der Affe schläft.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(2,"der Affe das Kind kennt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(3,"der Affe an das Kind denkt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(4,"Ihm graut.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen').
ts(5,"Der Affe graut",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen').
ts(6,"Affe schläft",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen').
ts(7,"der Affe kennt",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(8,"an das Kind schläft",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(9,"an das Kind den Affe kennt",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(10,"Die Tochter des Mannes schläft.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(11,"die Tochter Mannes",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(12,"der kleine Affe",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Spezifikator-Strukturen, Kopf-Adjunkt-Strukturen').
ts(13,"kleine der Affe",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Spezifikator-Strukturen, Kopf-Adjunkt-Strukturen').
ts(14,"kleine Affe der",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Spezifikator-Strukturen, Kopf-Adjunkt-Strukturen').
ts(15,"Das Eis in der Speisekammer schmilzt.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Spezifikator-Strukturen, Kopf-Adjunkt-Strukturen').
ts(16,"das Eis in schmilzt",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Spezifikator-Strukturen, Kopf-Adjunkt-Strukturen').

ts(17,"Jede Tochter eines Mitarbeiters schläft.",@decl,1,[2],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(18,"der mutmaßliche Affe",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(19,"Sein Affe schläft.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(20,"Der angeblich kleine Affe schläft.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(21,"Der Affe schläft wahrscheinlich.",@decl,1,[2],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(22,"Jeder Affe glaubt, dass ein Einhorn schläft.",@decl,1,[3],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(23,"Aicke schläft.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(24,"Er schläft.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').

ts(25,"Aicke kennt Conny.",@decl,2,[1,1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(26,"Der Affe kennt das Kind.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(27,"Der Affe kennt ein Kind.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(28,"Jeder Affe kennt jedes Kind.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(29,"Ein Kind kennt einen Mann.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(30,"Jeder Affe kennt ein Kind.",@decl,1,[2],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(31,"Eine Tochter eines Mitarbeiters kennt einen Affen.",@decl,1,[1],[14],[14],'Kapitel 5: Semantik, Skopus').

% Unterspezifikation des Linkings für Satzargument und NP-Argument.
ts(32,"Dass der Affe lacht, fetzt.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(33,"Der Affe fetzt.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').

ts(34,"das Eis der Speisekammer in",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(35,"dass das Kind dem Affen den Stock gibt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(36,"dass das Kind den Stock dem Affen gibt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(37,"Schläft er?",@interrog,1,[1],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(38,"Lacht das Kind oft?",@interrog,1,[1],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(39,"Lacht das Kind oft nicht?",@interrog,1,[2],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(40,"Lacht das Kind nicht oft?",@interrog,1,[2],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(41,"Kennt ein Kind den Roman?",@interrog,1,[1],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(42,"Kennt den Roman ein Kind?",@interrog,1,[1],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(43,"Aicke schläft schläft.",@decl,0,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(44,"Den Roman kennt und schläft er",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(45,"Kennt und liebt das Kind den Roman?",@interrog,1,[1],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(46,"Kennt und liebt den Roman das Kind?",@interrog,1,[1],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(47,"Kennt sie den Film und den Roman?",@interrog,1,[1],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
% Grammatiken mit zyklischer Spur lassen Folgendes zu:
% Koordination eines Verbletztverbs als Verbspur mit [den Stock _]
% Valenz der beiden Konjunkte muss gleich sein. Verb muss lexikalisch sein, weil sonst DSL zu none werden würde.
ts(48,"Kennt der Affe lacht und den Stock?",@interrog,0,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
% parallel
ts(49,"Gibt der Affe lacht und dem Kind den Stock?",@interrog,0,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').

% Spielt das Kind [spielt und lacht]. mit [spielt und lacht] statt Spur.
ts(50,"Spielt das Kind spielt und lacht",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').

ts(51,"dass das Kind dem Affen den Stock morgen gibt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(52,"dass das Kind dem Affen morgen den Stock gibt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(53,"dass das Kind morgen dem Affen den Stock gibt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(54,"dass morgen das Kind dem Affen den Stock gibt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(55,"Mann der",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(56,"der Speisekammer in",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(57,"das Kind kluge",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(58,"die in der Speisekammer Wurst",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(59,"dass Aicke den Stock gibt ihm",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').
ts(60,"dass das Kind den Roman",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 8: Argument- und Adjunktstellung im Mittelfeld und Verbbewegung').

ts(61,"Den Roman kennt er.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
ts(62,"Er lacht oft.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
ts(63,"Oft lacht er.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
ts(64,"Oft lacht er nicht.",@decl,2,[1,1],_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
ts(65,"Oft gibt er nicht dem Affen den Stock.",@decl,2,[4,4],_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
% Vorfeld kann nur einmal besetzt werden
ts(66,"Er den Stock gibt dem Affen.",@decl,0,[],_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
% Nur eine Lesart: [den Stock _i und lacht] muss ausgeschlossen werden.
ts(67,"Der Affe nimmt den Stock und lacht.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
% Satztyp:
ts(68,"Ein Affe nimmt einen Stock und das Kind lacht.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
ts(69,"Ein Affe nimmt einen Stock und lacht das Kind",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 9: Vorfeldbesetzung').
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
% Klaus ist ein Idiot und warum merkt das außer mir niemand?


ts(77,"Der Affe, der schläft, kennt das Kind.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').
ts(78,"die Speisekammer, in der er schläft",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').
% Relativsatz als Prämodifier
ts(79,"der, der schläft, Affe",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').
% Relativphrase nach dem finiten Satz
ts(80,"Der Affe, schläft der, kennt das Kind.",@decl,0,[],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').
% komplexe Relativphrase mit Relativwort in der postnominalen PP.
ts(81,"die Speisekammer, der Affe in der schläft",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').
ts(82,"Ein Affe, dessen Kind schläft, lacht.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').
% Wenn REL nicht nach oben gereicht wird, kann "der Affe" einfach als Relativphrase verwendet werden.
ts(83,"Der Affe, der Affe schläft, lacht",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').
% Relativsatz mit Verbspur statt mit overtem Verb
ts(84,"Der Affe, der den Stock, lacht",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').
ts(85,"Der Affe, dessen Stock und dessen Roman ich kenne, schläft.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').
ts(86,"Der Affe, von dessen Kind er ein Bild malt, lacht.",@decl,1,[2],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').

ts(87,"Der Affe, ein Bild von dessen Kind er malt, lacht.",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').
ts(88,"Der Affe, ein Bild dessen Kindes er malt, lacht.",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').
ts(89,"Der Affe, dessen Kind er ein Bild von malt, lacht.",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').
ts(90,"Der Affe, dessen Kindes er ein Bild malt, lacht.",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 10: Relativsätze').


ts(91,"Ich schlafe.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(92,"Du schläfst.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(93,"Er schläft.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(94,"Er schläfst.",@decl,0,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(95,"die Männern",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(96,"der kluge  Mann",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(97,"des klugen Mannes",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(98,"dem klugen Mann",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(99,"den klugen Mann",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(100,"die klugen Männer",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(101,"der klugen Männer",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(102,"den klugen Männern",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(103,"das kluge  Kind",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(104,"des klugen Kindes",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(105,"dem klugen Kind",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').

ts(106,"die klugen Kinder",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(107,"der klugen Kinder",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(108,"den klugen Kindern",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(109,"die kluge  Frau",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(110,"der klugen Frau",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(111,"die klugen Frauen",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(112,"der klugen Frauen",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(113,"den klugen Frauen",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(114,"ein   kluger Mann",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(115,"eines klugen Mannes",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(116,"einem klugen Mann",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(117,"einen klugen Mann",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(118,"ein   kluges Kind",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(119,"eines klugen Kindes",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(120,"einem klugen Kind",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(121,"eine  kluge  Frau",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(122,"einer klugen Frau",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(123,"seine kluge Frau",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(124,"sein kluger Mann",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(125,"sein kluges Kind",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(126,"seiner klugen Frau",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(127,"seines klugen Mannes",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(128,"seines klugen Kindes",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(129,"seinem klugen Mann",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(130,"seinem klugen Kind",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(131,"seinen klugen Mann",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(132,"ein kluger Beamter",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(133,"eines klugen Beamten",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(134,"einem klugen Beamten",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(135,"einen klugen Beamten",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(136,"eine kluge Beamte",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(137,"einer klugen Beamten",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(138,"der kluge Beamte",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(139,"des klugen Beamten",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(140,"dem klugen Beamten",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(141,"den klugen Beamten",@root,2,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(142,"die kluge Beamte",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(143,"der klugen Beamten",@root,2,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(144,"Die kleinen Kinder schlafen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(145,"Kleine Kinder schlafen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(146,"Die kleine Kinder schlafen.",@decl,0,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(147,"Kleinen Kinder schlafen.",@decl,0,[],_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').

% Kongruenz bei nominalem Argument von fetzen.
ts(148,"Ich fetze.",@decl,1,[1],[1],[1],'Kapitel 12: Kongruenz').
ts(149,"Du  fetzt.",@decl,1,[1],[1],[1],'Kapitel 12: Kongruenz').

% Koordinierte Subjekte verlangen den Plural.
ts(150,"Schlafen der Affe und das Kind?",@interrog,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').
ts(151,"Jede Frau und jeder Mann kennen ein Buch.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 12: Kongruenz').

%ts(152,"Er arbeitet der ganze Tag.", @decl,0,_Scopes,_Generated,_GeneratedSoft,'Kapitel 13: Kasus').
%t(126,"weil der ganze Tag gearbeitet wurde."@decl,0,'Kapitel 13: Kasus').

ts(153,"Dass Aicke lacht, freut mich.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 13: Kasus').
ts(154,"Dass Aicke lacht, freut er.",@decl,0,[],_Generated,_GeneratedSoft,'Kapitel 13: Kasus').
ts(155,"Dass Aicke lacht, wird mich freuen.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 13: Kasus').
% Die CP ist das Subjekt und darf nicht zusammen mit dem Infinitiv im Vorfeld stehen.
ts(156,"Dass Aicke lacht, freuen werde ich.",@decl,0,[],_Generated,_GeneratedSoft,'Kapitel 13: Kasus').
ts(157,"Dass Aicke lacht, freuen wird mich.",@decl,0,[],_Generated,_GeneratedSoft,'Kapitel 13: Kasus').



% Verbalkomplexe
ts(158,"dass er lachen wird",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex').
ts(159,"dass lachen er wird",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex').
ts(160,"dass er den Aufsatz lesen wird",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex').
ts(161,"dass lesen er den Aufsatz wird",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex').
ts(162,"dass er lesen den Aufsatz wird",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex').
ts(163,"Er wird den Aufsatz lesen dürfen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex').
ts(164,"Er wird das Lied singen dürfen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex').
ts(165,"Er wird lachen können wollen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex').

% Partial Verb Phrase Fronting
ts(166,"Lachen muss er.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + PVP').
ts(167,"Dem Kind erzählen muss er das Märchen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + PVP').
ts(168,"Ein Märchen erzählen muss er dem Kind.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + PVP').
ts(169,"Ein Märchen erzählen wird er ihm müssen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + PVP').
ts(170,"Müssen wird er ihm ein Märchen erzählen.",@decl,0,[],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + PVP').

% Oberfeldumstellung z.T. mit Ersatzinfinitiv
ts(171,"dass Aicke den Roman wird lesen dürfen",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + PVP').
ts(172,"dass Aicke den Roman lesen dürfen wird",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + PVP').
ts(173,"dass Aicke den Roman hat lesen dürfen",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + PVP').
ts(174,"dass Aicke den Roman lesen dürfen hat",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + PVP').
ts(175,"dass Aicke den Roman hat lesen gedurft",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + PVP').
ts(176,"dass Aicke den Roman wird haben lesen dürfen",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + PVP').
ts(177,"Aicke wird haben schlafen wollen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + Oberfeldumstellung').
ts(178,"Schlafen wollen wird Aicke haben.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + Oberfeldumstellung').
% Das hat zwei Lesarten, wenn man eine FLIP+-Spur erlaubt. Dann kann wird vor der Extraktionsspur stehen.
ts(179,"Einen Aufsatz lesen müssen, glaubt er, dass Aicke wird.",@decl,1,[4],_Generated,_GeneratedSoft,'Kapitel 14: Verbalkomplex + Oberfeldumstellung').

% scheinbar mehrfache Vorfeldbesetzung uncomment loding :- ['mehrfache-vorfeldbesetzung']. in theory.pl
% ts(180,"Der Frau das Buch gibt er nicht.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 14: Merhfache Vorfeldbesetzung').
% ts(181,"Der Frau den Aufsatz will er geben.",@decl,1,_Scopes,_Generated,_GeneratedSoft,'Kapitel 14: Merhfache Vorfeldbesetzung').
% ts(182,"Der Frau der Aufsatz gibt er.",@root,0,_Scopes,_Generated,_GeneratedSoft,'Kapitel 14: Merhfache Vorfeldbesetzung').
% ts(183,"Der Frau der Aufsatz will er geben.",@root,0,_Scopes,_Generated,_GeneratedSoft,'Kapitel 14: Merhfache Vorfeldbesetzung').

ts(184,"dass er ihn zu lesen scheint",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(185,"dass ihm zu grauen scheint",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
% Phasenverben brauchen kein Subjekt.
ts(186,"dass ihm zu grauen beginnt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(187,"dass es zu regnen beginnt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(188,"dass den Aufsatz zu lesen der Mann beginnt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(189,"dass den Aufsatz zu lesen der Mann versuchte",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(190,"dass den Aufsatz zu lesen der Mann dem Affen versprach",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(191,"dass den Aufsatz zu lesen der Mann den Affen zwingt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
% nur eine Lesart
ts(192,"dass der Mann den Aufsatz zu lesen beginnt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(193,"dass der Mann den Aufsatz zu lesen morgen beginnt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
% Leider auch mit Passiv: Er sieht von dem Affen geschalfen werden. Wenn man sehen ohne Subjekt zulässt:
% Er sieht ihm schlecht werden.
% Dann kann man unpersönliches Passiv unter sehen nicht ausschließen.
% Er sieht das Buch gelesen werden.
ts(194,"Er sieht den Affen schlafen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(195,"Er sieht es schlafen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(196,"Er versucht, den Aufsatz zu lesen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(197,"Er verspricht ihm, den Aufsatz zu lesen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(198,"Er zwingt ihn, den Aufsatz zu lesen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(199,"dass ihn der Mann zu lesen versucht",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(200,"dass ihn zu lesen der Mann versucht",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(201,"dass er ihn den Aufsatz lesen sah",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(202,"Zu lachen beginnt er.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(203,"Den Aufsatz zu lesen beginnt er.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
% es-expl < XP
ts(204,"dass zu regnen es beginnt",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
ts(205,"dass er es regnen sieht",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
% Das Objekt von kennen ist referentiell, also nur eine Lesart
ts(206,"dass es er kennt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').
% optional kohärentes Verb im Vorfeld: nur eine Analyse
ts(207,"Zu lachen beginnen wird er.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 15: Anhebung und Kontrolle').


% Langer Satz
% der mann, der den affen, der lacht, kennt, gibt der tochter eines mitarbeiters ein Buch, das jeder mitarbeiter einer frau, die den roman lesen wird, geben wird.
