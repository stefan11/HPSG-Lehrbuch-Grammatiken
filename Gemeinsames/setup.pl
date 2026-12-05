% -*- coding: utf-8; mode: trale-prolog -*-
% Gemeinsame Einstellungen aller Lehrbuchgrammatiken. Speicherwerte in MiB.
% Bei einer Grammatik-Neuladung erneut konsultieren (nicht ensure_loaded).

% Allgemeinste Erfüller der Typen beim Übersetzen berechnen (offline) statt
% Typ-Constraints zur Laufzeit an jedem Knoten durchzusetzen (online).
% Kapitel 17:
% Parse-Suite (343 Sätze, seriell): Summe 2:55 -> 1:17, langsamster Satz
% 4,41 -> 1,87 s (246), kein Satz mehr über 2 s; Analysen, Kanten (14978)
% und alle 223 Analysedateien (Bäume, MRS) identisch. Generierung 1067/1068
% identisch, kaum schneller. Laden kalt 42,5 -> 36,0 s, warm unverändert.
:- ale_flag(mgsat,_,offline).

:- ale_flag(msl,_,off).
% Inkonsistente Regeln nicht vorab berechnen.
:- ale_flag(efdcheck,_,on).
% Verbspuren nur bei einem plausiblen Filler in die Chart aufnehmen.
:- ale_flag(head_movement_filter,_,on).

% Das Lexikon wird so weit wie möglich gecacht.
:- ale_flag(lex_stem_cache,_,on).

% Der übersetzte Code für Typ-Promotion und Unifikation wird auf der Platte
% gecacht (Standard: ~/.cache/trale-sig) und bei unveränderter Signatur
% geladen statt neu übersetzt. Abschalten mit off, anderes Verzeichnis mit
% :- ale_flag(sig_cache,_,'/pfad/zum/verzeichnis').
:- ale_flag(sig_cache,_,on).

% Am Ende des Ladens die gesamte Ladezeit der Grammatik ausgeben.
:- ale_flag(grammar_load_time,_,on).

% Zeige alle morphologischen Formen, die über Lexikoneregeln erzeugt werden.
% In Kapiteln kann Ausgabe von Flexionsmerkmalen konfiguriert werden.
% Pro Kapitel einschalten.
%:- ale_flag(morphoutput,_,on).

% Zusätzliche Wörter ohne Eingaberelationen bei der Generierung ausschließen.
% Kapitel 16 verwendet weiterhin generator_input_lexicon=empty_only. In setup.pl erlaubt
% generator_input_lexicon_exceptions([von,durch]). diese zusaetzlichen Woerter ohne eigene
% Semantikrelation. Die Liste kann erweitert werden; mehrfache Eintraege werden zusammengefasst. Die
% Ausnahme gilt nur fuer empty_only, nicht fuer die strikte Einstellung „on“. Die vorhandenen
% Pronomenrelationen sichern weiterhin deren Abdeckung. Test tg(18) erwartet für „Der Mann liest
% den Roman.“ zwei Aktiv- und drei Passivstellungen.
:- ale_flag(generator_input_lexicon,_,empty_only).

% Berücksichtigt gen_pathes(X). Wenn dort Syntax-Pfade angegeben sind, werden für V1-Sätze keine dass-Sätze generiert.
:- ale_flag(generator_gen_pathes, _, on).

% Wenn Typ-Constraints inkonsistent sind, werden sie standardmäßig durch true ersetzt.
% Das ist gefährlich, weil dann das Laden des Lexikons verrückt werden kann.
% Mit diesem Flag kann man einen Abbruch erzwingen.
% Mit `warning` erhält man das bisherige Verhalten. 
:- ale_flag(unsatisfiable_when, _, error).

% Obergrenze; das gemeinsame Speicherbudget kann die Parallelität verringern.
use_cpus_parallel(10).
test_total_memory_limit(system). % verfügbaren Systemspeicher dynamisch nutzen
test_system_memory_reserve(4096). % 4 GiB Systempuffer

% Wenn nach 5 Sekunden weiterhin **alle Worker warten und keiner fortfahren kann**, bricht TRALE den größten wartenden Test ab. Dieser wird als **fehlgeschlagen und unvollständig** gemeldet; sein Speicher wird freigegeben.

% Die anderen Tests können anschließend weiterlaufen oder fortgesetzt werden. Der abgebrochene Test wird nicht automatisch wiederholt.

% Bei einem seriellen Lauf bricht entsprechend der aktuelle Test ab, danach folgt der nächste.

test_system_memory_wait(5000).    % bei Systemknappheit bis zu 5 Sekunden warten
test_memory_reserve(1024).     % 1 GiB für Wachstum zwischen Kontrollpunkten
% on, off oder eine Liste aus start, defer, pause, resume, abort, serial.
test_memory_messages(off).

% CPU-Zeit in Millisekunden für Generierung und Parsing/Skopus bei testall.
% Interaktives p_and_g wird dadurch nicht begrenzt.
generator_test_timeout(1200000). % 20 Minuten

% generator_test_timeout(2400000). % 40 Minuten

%generator_test_timeout_without_soft_constraints(2400000). % 40 Minuten

generator_test_timeout_without_soft_constraints(4800000). % 80 Minuten

:- [tokenization].
% SVG in der auf dem Mac eingestellten Anwendung öffnen.
graphviz_option(svg,'sleep 0.5; open').
:- trale_milca_version('2.7.12') -> true; ['new-trale.pl'].
:- chart_display.
:- nochart_debug.
:- german.
:- notcl_warnings.

% Display AVMs after parsing/generation
%:- avm.  % default
%:- noavm.


%gen_chart_on.     % Live-Anzeige beim Generieren
%gen_chart.        % anschließend Chart untersuchen
%gen_chart_off.    % Live-Anzeige ausschalten