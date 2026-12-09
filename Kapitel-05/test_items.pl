% -*- coding: utf-8; mode: trale-prolog -*-

% ts(Nr, Satz, Root, Parses, Skopuslesarten, Generiert, GeneriertSoft, Kommentar).
% Beide Generierungsfelder: erwartete Anzahl pro Parsing-Lesart, z.B. [7] oder [7,7].
% Generiert: Rohgrammatik, ohne gewichtete LP-/Soft-Constraint-Ablehnung.
% GeneriertSoft: Generierung mit gewichteten LP-/Soft-Constraints.
% _Generated, _GeneratedSoft: noch keine genaue Erwartung festgelegt.
% Bei der Umstellung auf ts/8 wurde der bisherige Wert in beide Felder kopiert.

ts(1,"Der Affe schläft.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(2,"der Affe das Kind kennt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(3,"der Affe an das Kind denkt",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(4,"Ihm graut.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen').
ts(5,"Der Affe graut",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen').
ts(6,"Affe schläft",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen').
ts(7,"der Affe kennt",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(8,"an das Kind schläft",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(9,"an das Kind den Affe kennt",@root,0,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
ts(10,"die Tochter des Mannes schläft.",@root,1,[],_Generated,_GeneratedSoft,'Kapitel 4: Valenz, Kopfmerkmale, Kopfmerkmalsprinzip, Kopf-Komplement-Strukturen, Kopf-Spezifikator-Strukturen').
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
ts(21,"der Affe wahrscheinlich schläft.",@decl,1,[2],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(22,"Jeder Affe glaubt, dass ein Einhorn schläft.",@decl,1,[3],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(23,"Aicke schläft.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(24,"Er schläft.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').

% examples for utool equivalence chart reduction
% 1 scoping
ts(25,"Aicke Conny kennt.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').

% 1 scoping
ts(26,"Der Affe kennt das Kind.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').

% 1 scoping
ts(27,"Der Affe kennt ein Kind.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').

% 1 scoping
ts(28,"Jeder Affe kennt jedes Kind.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').

% 1 scoping
ts(29,"Ein Kind kennt einen Mann.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').

% 2 scopings?
ts(30,"Jeder Affe kennt ein Kind.",@decl,1,[2],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').

ts(31,"Eine Tochter eines Mitarbeiters kennt einen Affen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').

% Verschiedene Linkings für Satzargument und NP-Argument.
ts(32,"Dass der Affe lacht, fetzt.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').
ts(33,"Der Affe fetzt.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').


/*
ts(34,"Eine Tochter eines Mitarbeiters kennt einen Affen.",@decl,1,[1],_Generated,_GeneratedSoft,'Kapitel 5: Semantik, Skopus').

ts(35,"Eine Tochter eines Mitarbeiters kennt einen Affen.",_Root,1,_Scopes,_Generated,_GeneratedSoft,'').

% scopings only make sense if a description is given
% ts(36,"Eine Tochter eines Mitarbeiters kennt einen Affen.",1,[1]).

%t(33,"Eine Tochter eines Mitarbeiters kennt einen Affen.",@decl,1).

ts(37,"Eine Tochter eines Mitarbeiters kennt einen Affen.",@decl,1,[1],_Generated,_GeneratedSoft,'').

*/

