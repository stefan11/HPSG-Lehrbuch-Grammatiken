% -*- coding: utf-8; mode: trale-prolog -*-

% Sätze aus dem Bewertungs-Gym (Kapitel 17, test_items_gym.pl), die Kapitel 15
% analysieren kann; die anderen enthalten Wörter oder Konstruktionen, die es
% hier noch nicht gibt. Nummern und Erwartungen wie in Kapitel 17.
% Format wie ts/8. TRALE verwendet sie standardmäßig nur in Läufen ohne
% Generierungs-Constraints (Roh-Läufe), siehe ale_flag(gym_items,_,raw|on|off).
% Wird in theory.pl nach test_items geladen.

ts_gym(1006,"Das Märchen muss dem Kind er erzählen.",@decl,1,_,_,_,'Gym: eigener Satz').
ts_gym(1009,"dass der Mann ihn zu lesen versucht",@root,1,_,_,_,'Gym: eigener Satz').
ts_gym(1022,"Der Mann kennt den Affen.",@decl,1,_,_,_,'Gym: eigener Satz').
ts_gym(1023,"Der Mann liebt den Affen.",@decl,1,_,_,_,'Gym: eigener Satz').
ts_gym(1024,"Ein Märchen erzählen muss dem Kind er.",@decl,1,_,_,_,'Gym: eigener Satz').
ts_gym(1029,"Er sieht ihn den Aufsatz lesen müssen.",@decl,1,_,_,_,'Gym: eigener Satz').
ts_gym(1030,"Er sieht ihn lachen müssen.",@decl,1,_,_,_,'Gym: eigener Satz').
ts_gym(1032,"Er wird den Aufsatz zu lesen dem Mann versprechen.",@decl,1,_,_,_,'Gym: eigener Satz').
ts_gym(1033,"Er wird den Aufsatz zu lesen versuchen.",@decl,1,_,_,_,'Gym: eigener Satz').
ts_gym(1050,"Verspricht ihm den Aufsatz zu lesen ein Mann?",@interrog,1,_,_,_,'Gym: eigener Satz').

% Ursprüngliche Fassungen mit "den jedes Kind kennt" (in Kapitel 17 Passiv
% und attributives Partizip im Relativsatz: viele NP-Varianten).
ts_gym(1088,"Zu lesen verspricht ihm den Aufsatz der Mann, den jedes Kind kennt.",@decl,1,_,_,_,'Gym: eigener Satz').  % = 1073
ts_gym(1089,"Zu lesen verspricht ihm den Aufsatz ein Mann, den jedes Kind kennt.",@decl,1,_,_,_,'Gym: eigener Satz').  % = 1074
