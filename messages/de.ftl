no-links =
    .text = KEINE LINKS
    .tts = Keine Verbindungen
    .morse = KEINE LINKS

incoming-text =
    .text = { $source } sagt: { $body }
    .tts = { $kind ->
        [node] Knoten { $source } sagt: { $body }
       *[callsign] { $source } sagt: { $body }
        }
    .morse = { $source } SAGT { $body }

peer-connected-local =
    .text = { $peer } verbunden
    .tts = { $peer } verbunden
    .morse = { $peer } VERBUNDEN

peer-disconnected-local =
    .text = { $peer } getrennt
    .tts = { $peer } getrennt
    .morse = { $peer } GETRENNT

link-status =
    .text = { $count ->
        [1] LINK { $peer } { $mode ->
            [transceive] SENDEN EMPFANGEN
            [monitor] NUR EMPFANG
           *[local] LOKAL
        }
       *[other] { $count } LINKS { $peer } { $mode ->
            [transceive] SENDEN EMPFANGEN
            [monitor] NUR EMPFANG
           *[local] LOKAL
        }
    }
    .tts = { $count ->
        [1] Verbindung mit { $peer }, { $mode ->
            [transceive] Senden und Empfangen
            [monitor] nur Empfang
           *[local] lokal
        }
       *[other] { $count } Verbindungen. { $peer }, { $mode ->
            [transceive] Senden und Empfangen
            [monitor] nur Empfang
           *[local] lokal
        }
    }
    .morse = { $count ->
        [1] LINK { $peer } { $mode ->
            [transceive] SENDEN EMPFANGEN
            [monitor] NUR EMPFANG
           *[local] LOKAL
        }
       *[other] { $count } LINKS { $peer } { $mode ->
            [transceive] SENDEN EMPFANGEN
            [monitor] NUR EMPFANG
           *[local] LOKAL
        }
    }

last-keyed-none =
    .text = KEINE SENDUNG
    .tts = Keine Station hat bisher gesendet
    .morse = KEINE SENDUNG

last-keyed =
    .text = ZULETZT { $peer }
    .tts = Zuletzt gesendet hat Knoten { $peer }
    .morse = ZULETZT { $peer }

peer-connected-third-party =
    .text = { $first } MIT { $second } VERBUNDEN
    .tts = { $first } mit { $second } verbunden
    .morse = { $first } MIT { $second } VERBUNDEN

peer-disconnected-third-party =
    .text = { $first } VON { $second } GETRENNT
    .tts = { $first } von { $second } getrennt
    .morse = { $first } VON { $second } GETRENNT

day-of-week =
    .text = { $day ->
        [sunday] Sonntag
        [monday] Montag
        [tuesday] Dienstag
        [wednesday] Mittwoch
        [thursday] Donnerstag
        [friday] Freitag
        *[saturday] Samstag
    }
    .tts = { $day ->
        [sunday] Sonntag
        [monday] Montag
        [tuesday] Dienstag
        [wednesday] Mittwoch
        [thursday] Donnerstag
        [friday] Freitag
        *[saturday] Samstag
    }
    .morse = { $day ->
        [sunday] SONNTAG
        [monday] MONTAG
        [tuesday] DIENSTAG
        [wednesday] MITTWOCH
        [thursday] DONNERSTAG
        [friday] FREITAG
        *[saturday] SAMSTAG
    }

greeting-morning =
    .text = Guten Morgen
    .tts = Guten Morgen
    .morse = GUTEN MORGEN

greeting-afternoon =
    .text = Guten Tag
    .tts = Guten Tag
    .morse = GUTEN TAG

greeting-evening =
    .text = Guten Abend
    .tts = Guten Abend
    .morse = GUTEN ABEND

time-announcement =
    .text = { $greeting_text }. Es ist { $time }.
    .tts = { $greeting_tts }. Es ist { $time }.
    .morse = { $time }

# The renderer supplies distinct written and spoken clock components. The join
# argument keeps the locale's component order when the controller assembles PCM.
clock-twelve-hour =
    .text = { $clock }
    .tts = { $hour ->
        [eins] ein
       *[other] { $hour }
    }{ $join }Uhr{ $exact_hour ->
        [yes] { "" }
       *[no] { $join }{ $minute }{ $include_seconds ->
            [yes] { $join }und{ $join }{ $second_number ->
                [1] eine{ $join }Sekunde
               *[other] { $second }{ $join }Sekunden
            }
           *[no] { "" }
        }
    }{ $join }{ $period ->
        [am] A M
       *[pm] P M
    }
    .morse = { $clock }

clock-twenty-four-hour =
    .text = { $clock }
    .tts = { $hour ->
        [eins] ein
       *[other] { $hour }
    }{ $join }Uhr{ $exact_hour ->
        [yes] { "" }
       *[no] { $join }{ $minute }{ $include_seconds ->
            [yes] { $join }und{ $join }{ $second_number ->
                [1] eine{ $join }Sekunde
               *[other] { $second }{ $join }Sekunden
            }
           *[no] { "" }
        }
    }
    .morse = { $clock }

clock-padded =
    .text = { $number }
    .tts = { $number ->
        [0] null{ $join }null
        [1] eins
       *[other] null{ $join }{ clock-cardinal.tts }
    }
    .morse = { $number }

clock-cardinal =
    .text = { $number }
    .tts = { $number ->
        [0] null
        [1] eins
        [2] zwei
        [3] drei
        [4] vier
        [5] fünf
        [6] sechs
        [7] sieben
        [8] acht
        [9] neun
        [10] zehn
        [11] elf
        [12] zwölf
        [13] dreizehn
        [14] vierzehn
        [15] fünfzehn
        [16] sechzehn
        [17] siebzehn
        [18] achtzehn
        [19] neunzehn
        [20] zwanzig
        [21] einundzwanzig
        [22] zweiundzwanzig
        [23] dreiundzwanzig
        [24] vierundzwanzig
        [25] fünfundzwanzig
        [26] sechsundzwanzig
        [27] siebenundzwanzig
        [28] achtundzwanzig
        [29] neunundzwanzig
        [30] dreißig
        [31] einunddreißig
        [32] zweiunddreißig
        [33] dreiunddreißig
        [34] vierunddreißig
        [35] fünfunddreißig
        [36] sechsunddreißig
        [37] siebenunddreißig
        [38] achtunddreißig
        [39] neununddreißig
        [40] vierzig
        [41] einundvierzig
        [42] zweiundvierzig
        [43] dreiundvierzig
        [44] vierundvierzig
        [45] fünfundvierzig
        [46] sechsundvierzig
        [47] siebenundvierzig
        [48] achtundvierzig
        [49] neunundvierzig
        [50] fünfzig
        [51] einundfünfzig
        [52] zweiundfünfzig
        [53] dreiundfünfzig
        [54] vierundfünfzig
        [55] fünfundfünfzig
        [56] sechsundfünfzig
        [57] siebenundfünfzig
        [58] achtundfünfzig
        [59] neunundfünfzig
       *[other] { $number }
    }
    .morse = { $number }

binding-node =
    .text = { $node }
    .tts = Knoten,{ $digits }
    .morse = { $node }

binding-date =
    .text = { $date }
    .tts = { $date }
    .morse = { $date }

binding-time =
    .text = { $clock }
    .tts = { $clock }
    .morse = { $clock }

site-time =
    .text = { $time }
    .tts = Es ist { $time }.
    .morse = { $time }

site-temperature =
    .text = Temperatur: { $temperature }
    .tts = Die Temperatur beträgt { $temperature }.
    .morse = TEMP { $temperature }

site-link-status =
    .text = { $links }
    .tts = { $links }
    .morse = { $links }

site-value-unavailable =
    .text = { $label } nicht verfügbar
    .tts = { $label } ist nicht verfügbar.
    .morse = { $label } NICHT VERFUEGBAR

site-query-unavailable =
    .text = Angefragter Messwert nicht verfügbar
    .tts = Der angefragte Messwert ist nicht verfügbar.
    .morse = MESSWERT NICHT VERFUEGBAR

site-meter-report =
    .text = { $label }: { $value }{ $unit }
    .tts = { $label }: { $value }{ $unit }.
    .morse = { $label } { $value }{ $unit }

site-input-active =
    .text = { $label } aktiv
    .tts = { $label } ist aktiv.
    .morse = { $label } AKTIV

site-input-inactive =
    .text = { $label } inaktiv
    .tts = { $label } ist inaktiv.
    .morse = { $label } INAKTIV

site-unit-volts =
    .text = Volt
    .tts = Volt
    .morse = V

site-unit-amps =
    .text = Ampere
    .tts = Ampere
    .morse = A

site-unit-celsius =
    .text = Grad Celsius
    .tts = Grad Celsius
    .morse = C

site-unit-watts =
    .text = Watt
    .tts = Watt
    .morse = W

site-unit-joules =
    .text = Joule
    .tts = Joule
    .morse = J

site-unit-rpm =
    .text = U/min
    .tts = Umdrehungen pro Minute
    .morse = U/min

site-unit-percent =
    .text = Prozent
    .tts = Prozent
    .morse = PROZENT

loop-rejected =
    .text = Verbindung mit Knoten { $node } abgelehnt: Schleifengefahr
    .tts = Verbindung mit { $node } abgelehnt. Sie würde eine Verbindungsschleife bilden.
    .morse = LINK ZU { $node } ABGELEHNT SCHLEIFE

remote-command-unsupported =
    .text = Knoten { $node } unterstützt keine Fernbefehle
    .tts = { $node } unterstützt keine Fernbefehle.
    .morse = Knoten { $node } unterstuetzt keine Fernbefehle

echo-peer-identity =
    .text = { $mode ->
        [callsign] { $callsign }
        [both] Knoten { $node } { $callsign }
       *[node] Knoten { $node }
    }
    .tts = { $mode ->
        [callsign] { $callsign }
        [both] Knoten { $node } { $callsign }
       *[node] Knoten { $node }
    }
    .morse = { $mode ->
        [callsign] { $callsign }
        [both] KNOTEN { $node } { $callsign }
       *[node] KNOTEN { $node }
    }

priority-group-selected =
    .text = { $group }: Knoten { $peer } verbunden
    .tts = { $group }. { $peer } verbunden.
    .morse = { $group } KNOTEN { $peer } VERBUNDEN

priority-group-unavailable =
    .text = { $group } NICHT VERFUEGBAR
    .tts = { $group } ist nicht verfügbar.
    .morse = { $group } NICHT VERFUEGBAR

scheduled-link-change =
    .text = { $direction ->
        [connect] Verbindung mit { $target } in { $time_remaining }
       *[disconnect] Trennung von { $target } in { $time_remaining }
        }
    .tts = { scheduled-link-change.text }
    .morse = { $direction ->
        [connect] LINK ZU { $target } IN { $time_remaining }
       *[disconnect] TRENNUNG VON { $target } IN { $time_remaining }
        }

repeater-timed-out =
    .text = Sendezeit des Relais nach { $duration } abgelaufen.
    .tts = Sendezeit des Relais nach { $duration } abgelaufen.
    .morse = SENDEZEIT NACH { $duration } ABGELAUFEN

repeater-timeout-cleared =
    .text = Sendezeitbegrenzung des Relais zurückgesetzt.
    .tts = Sendezeitbegrenzung des Relais zurückgesetzt.
    .morse = SENDEZEIT ZURUECKGESETZT

duration-unit =
    .text = { $unit ->
        [month] { $count ->
            [one] { $count } Monat
           *[other] { $count } Monate
            }
        [week] { $count ->
            [one] { $count } Woche
           *[other] { $count } Wochen
            }
        [day] { $count ->
            [one] { $count } Tag
           *[other] { $count } Tage
            }
        [hour] { $count ->
            [one] { $count } Stunde
           *[other] { $count } Stunden
            }
        [minute] { $count ->
            [one] { $count } Minute
           *[other] { $count } Minuten
            }
       *[second] { $count ->
            [one] { $count } Sekunde
           *[other] { $count } Sekunden
            }
        }
    .tts = { duration-unit.text }
    .morse = { $count }{ $unit ->
        [month] MON
        [week] W
        [day] T
        [hour] H
        [minute] MIN
       *[second] S
        }

duration-join =
    .text = { $position ->
        [last] { $head } und { $tail }
       *[more] { $head }, { $tail }
        }
    .tts = { duration-join.text }
    .morse = { $head } { $tail }

parrot-levels =
    .text = Spitzenpegel { $peak_dbfs } dBFS. Effektivpegel { $rms_dbfs } dBFS.
    .tts = Spitzenpegel { $peak_dbfs } dBFS. Effektivpegel { $rms_dbfs } dBFS.
    .morse = SPITZE { $peak_dbfs } DBFS RMS { $rms_dbfs } DBFS
pad-test-empty =
    .text = keine Ziffern
    .tts = keine Ziffern
    .morse = KEINE ZIFFERN
pad-test-overflow =
    .text = zu viele Ziffern
    .tts = zu viele Ziffern
    .morse = ZU VIELE ZIFFERN
dtmf-symbol =
    .text = { $symbol }
    .tts = { $kind ->
        [star] Stern
        [pound] Raute
       *[other] { $symbol }
        }
    .morse = { $kind ->
        [star] STERN
        [pound] RAUTE
       *[other] { $symbol }
        }

# Remote-base results. Selector numbers are stable machine identifiers.
remote-applied =
    .text = { remote-applied.tts }
    .tts = Fernbefehl ausgeführt.
    .morse = FERN OK
remote-error =
    .text = { remote-error.tts }
    .tts = { $reason ->
        [busy] Das ferngesteuerte Funkgerät ist belegt. Bitte erneut versuchen.
        [stopped] Das ferngesteuerte Funkgerät ist nicht verfügbar.
        [stale_source] Fernbefehl abgebrochen.
       *[rejected] Fernbefehl fehlgeschlagen. Fehler { $code }.
        }
    .morse = FERN { $reason ->
        [busy] BELEGT
        [stopped] STOPP
        [stale_source] ABBR
       *[rejected] ERR { $code }
        }
remote-unit =
    .text = { remote-unit.tts }
    .tts = { $units ->
        [1] Hertz
        [2] Milliwatt
        [3] D C S
        [4] Dezibel
        [5] Wörter pro Minute
        [6] Verhältnis
       *[0] { "" }
        }
    .morse = { $units ->
        [1] HZ
        [2] MW
        [3] DCS
        [4] DB
        [5] WPM
        [6] VERH
       *[0] { "" }
        }
remote-setting-name =
    .text = { remote-setting-name.tts }
    .tts = { $selector ->
        [1] Empfangsfrequenz
        [2] Sendefrequenz
        [3] Betriebsart
        [4] Durchlassbandbreite
        [5] Empfangs-V F O
        [6] Sende-V F O
        [7] Splitbetrieb
        [8] Relaisablage
        [9] Empfangsfeinabstimmung
        [10] Sendefeinabstimmung
        [11] Sendeleistung
        [12] Sende-C T C S S
        [13] Empfangs-C T C S S
        [14] Sende-D C S
        [15] Empfangs-D C S
        [16] C T C S S erzeugen
        [17] C T C S S auswerten
        [20] Sendetaste
        [21] Trägererkennung
        [100] Audioverstärkung
        [101] Hochfrequenzverstärkung
        [102] Mikrofonverstärkung
        [103] Rauschsperre
        [104] Kompression
        [105] Automatische Verstärkungsregelung
        [106] Z F-Verschiebung
        [107] Vorverstärker
        [108] Dämpfungsglied
        [109] Rauschminderung
        [110] Kerbfilter
        [111] Morsetempo
        [200] Antenne
        [300] Störaustaster
        [301] Rauschminderung aktiv
        [302] Automatischer Kerbfilter
        [303] Manueller Kerbfilter
        [304] Kompressor aktiv
        [305] Antennenanpassgerät aktiv
        [306] Mithören
        [307] Empfangsfeinabstimmung aktiv
        [308] Sendefeinabstimmung aktiv
        [400] Quelle des Encoders
        [401] Signalquelle des Decoders
        [402] Programmierquelle des Decoders
        [403] Sende-D C S invertiert
        [404] Empfangs-D C S invertiert
       *[other] Einstellung { $selector }
        }
    .morse = EINST { $selector }
remote-value =
    .text = { remote-value.tts }
    .tts = { remote-setting-name.tts }: { $value } { remote-unit.tts }.
    .morse = { remote-setting-name.morse } { $value } { remote-unit.morse }
remote-state =
    .text = { remote-state.tts }
    .tts = { $state ->
        [requested] Angeforderte Einstellungen.
        [applied] Übernommene Einstellungen.
        [observed] Ausgelesene Einstellungen.
       *[memory] Gespeicherte Einstellungen.
        } { $available ->
        [0] Nicht verfügbar.
       *[1] { "" }
        }
    .morse = { $state ->
        [requested] SOLL
        [applied] UEBERN
        [observed] IST
       *[memory] SPEICH
        } { $available ->
        [0] N A
       *[1] { "" }
        }
remote-field-name =
    .text = { remote-field-name.tts }
    .tts = { $field ->
        [rx_hz] Empfangsfrequenz in Hertz
        [tx_hz] Sendefrequenz in Hertz
        [mode] Betriebsart
        [bandwidth_hz] Durchlassbandbreite in Hertz
        [rx_vfo] Empfangs-V F O
        [tx_vfo] Sende-V F O
        [split] Splitbetrieb aktiv
        [offset_hz] Ablage in Hertz
        [rit_hz] Empfangsfeinabstimmung in Hertz
        [rit_enabled] Empfangsfeinabstimmung aktiv
        [xit_hz] Sendefeinabstimmung in Hertz
        [xit_enabled] Sendefeinabstimmung aktiv
        [power_mw] Leistung in Milliwatt
        [channel] Kanal
        [encode_source] Quelle des Encoders
        [encode_control_source] Steuerquelle des Encoders
        [encode_enabled] Encoder aktiv
        [encode_ctcss_tenths_hz] C T C S S-Sendefrequenz in Hertz
        [encode_dcs_bits] D C S-Sendecode
        [encode_inverted] Encoder invertiert
        [decode_source] Quelle des Decoders
        [decode_control_source] Steuerquelle des Decoders
        [decode_enabled] Decoder aktiv
        [decode_ctcss_tenths_hz] C T C S S-Empfangsfrequenz in Hertz
        [decode_dcs_bits] D C S-Empfangscode
        [decode_inverted] Decoder invertiert
        [tx_inhibited] Senden gesperrt
        [receive_permitted] Empfang freigegeben
        [serviced_ptt] Angewendeter Sendetastenzustand
        [running] Suchlauf läuft
        [paused] Suchlauf pausiert
        [list] Suchlaufliste
        [activity_hold] Suchlauf hält bei Aktivität
        [direction] Suchlaufrichtung
        [priority] Prioritätsspeicher
        [failed_memory] Fehlerhafter Speicherplatz
        [last_error] Letzter Suchlauffehler
        [deadline_ms] Zeit bis zur nächsten Aktion in Millisekunden
        [skipped] Übersprungene Einträge
        [dwell_ms] Verweildauer in Millisekunden
        [resume_delay_ms] Wartezeit bis zur Fortsetzung in Millisekunden
       *[memory] Aktueller Speicherplatz
        }
    .morse = { $field ->
        [rx_hz] RX HZ
        [tx_hz] TX HZ
        [mode] MODE
        [bandwidth_hz] BW HZ
        [rx_vfo] RX VFO
        [tx_vfo] TX VFO
        [split] SPLIT
        [offset_hz] OFFSET HZ
        [rit_hz] RIT HZ
        [rit_enabled] RIT
        [xit_hz] XIT HZ
        [xit_enabled] XIT
        [power_mw] PWR MW
        [channel] CH
        [encode_source] ENC SRC
        [encode_control_source] ENC CTRL
        [encode_enabled] ENC
        [encode_ctcss_tenths_hz] ENC HZ
        [encode_dcs_bits] ENC DCS
        [encode_inverted] ENC INV
        [decode_source] DEC SRC
        [decode_control_source] DEC CTRL
        [decode_enabled] DEC
        [decode_ctcss_tenths_hz] DEC HZ
        [decode_dcs_bits] DEC DCS
        [decode_inverted] DEC INV
        [tx_inhibited] TX INH
        [receive_permitted] RX OK
        [serviced_ptt] PTT SET
        [running] SCAN
        [paused] PAUSE
        [list] LIST
        [activity_hold] HOLD
        [direction] DIR
        [priority] PRI
        [failed_memory] FAIL MEM
        [last_error] SCAN ERR
        [deadline_ms] NEXT MS
        [skipped] SKIP
        [dwell_ms] DWELL MS
        [resume_delay_ms] RESUME MS
       *[memory] SPEICH
        }
remote-field-value =
    .text = { remote-field-value.tts }
    .tts = { $field ->
        [mode] { $enum ->
            [1] F M
            [2] A M
            [3] Oberes Seitenband
            [4] Unteres Seitenband
           *[other] { $value }
            }
        [encode_source] { $enum ->
            [1] D S P des Controllers
            [2] Extern
            [3] Funkgerät
           *[other] { $value }
            }
        [decode_source] { $enum ->
            [1] D S P des Controllers
            [2] Extern
            [3] Funkgerät
           *[other] { $value }
            }
       *[other] { $value }
        }
    .morse = { $field ->
        [mode] { $enum ->
            [1] FM
            [2] AM
            [3] USB
            [4] LSB
           *[other] { $value }
            }
       *[other] { $value }
        }
remote-field =
    .text = { remote-field.tts }
    .tts = { remote-field-name.tts } { $available ->
        [0] nicht verfügbar
       *[1] { remote-field-value.tts }
        }.
    .morse = { remote-field-name.morse } { $available ->
        [0] N A
       *[1] { remote-field-value.morse }
        }
remote-entry =
    .text = { remote-entry.tts }
    .tts = { $catalog ->
        [memories] Speicherplatz
       *[scans] Suchlaufliste
        } { $selector }, { $name }.
    .morse = { $catalog ->
        [memories] SPEICH
       *[scans] SCAN
        } { $selector } { $name }
remote-capability =
    .text = { remote-capability.tts }
    .tts = { remote-setting-name.tts }, Code { $selector }. Lesen { $read }, Schreiben { $write }. { $minimum } bis { $maximum } { remote-unit.tts }, { $places } Dezimalstellen.
    .morse = SET { $selector } R { $read } W { $write } MIN { $minimum } MAX { $maximum } { remote-unit.morse } DP { $places }
remote-choice =
    .text = { remote-choice.tts }
    .tts = Auswahlcode { $selector }, Option { $value }.
    .morse = SET { $selector } VAL { $value }
remote-empty =
    .text = { remote-empty.tts }
    .tts = Keine weiteren { $catalog ->
        [capabilities] Einstellungen
        [memories] Speicherplätze
       *[scans] Suchlauflisten
        }.
    .morse = ENDE { $catalog ->
        [capabilities] SET
        [memories] SPEICH
       *[scans] SCAN
        }

dtmf-macro-stopped =
    .text = Befehlsmakro gestoppt
    .tts = Befehlsmakro gestoppt
    .morse = MAKRO GESTOPPT

phone-authentication =
    .text = { $state ->
        [login] Mailboxnummer eingeben, dann die Rautetaste drücken
        [password] Passwort eingeben, dann die Rautetaste drücken
        [authenticated] Anmeldung erfolgreich
        [unavailable] Vorgang nicht verfügbar
        [failed] Befehl fehlgeschlagen
       *[retry] Anmeldung fehlgeschlagen. Geben Sie Ihre Mailboxnummer ein und drücken Sie die Rautetaste.
        }
    .tts = { $state ->
        [login] Geben Sie Ihre Mailboxnummer ein und drücken Sie die Rautetaste
        [password] Geben Sie Ihre PIN ein und drücken Sie die Rautetaste
        [authenticated] Anmeldung erfolgreich
        [unavailable] Vorgang nicht verfügbar
        [failed] Befehl fehlgeschlagen
       *[retry] Anmeldung fehlgeschlagen. Geben Sie Ihre Mailboxnummer ein und drücken Sie die Rautetaste.
        }
    .morse = { $state ->
        [login] MAILBOX RAUTE
        [password] PASSWORT RAUTE
        [authenticated] ANMELDUNG OK
        [unavailable] VORGANG NICHT VERFUEGBAR
        [failed] BEFEHL FEHLER
       *[retry] ANMELDUNG FEHLER MAILBOX RAUTE
        }

operation-result =
    .text = { operation-result.tts }
    .tts = { $result ->
        [unavailable] Vorgang nicht verfügbar
        [muted] Stummgeschaltet
        [unmuted] Stummschaltung aufgehoben
        [failed] Befehl fehlgeschlagen
       *[completed] Befehl ausgeführt
        }
    .morse = { $result ->
        [unavailable] VORGANG NICHT VERFUEGBAR
        [muted] STUMM
        [unmuted] TON EIN
        [failed] BEFEHL FEHLER
       *[completed] BEFEHL OK
        }

phone-dial-failure =
    .text = { phone-dial-failure.tts }
    .tts = { $reason ->
        [busy] Die Leitung ist besetzt.
        [unanswered] Der Anruf wurde nicht angenommen.
        [declined] Der Anruf wurde abgelehnt.
       *[failed] Der Anruf konnte nicht verbunden werden.
        }
    .morse = ANRUF FEHLER

voice-menu =
    .text = { voice-menu.tts }
    .tts = { $state ->
        [mailbox] Geben Sie Ihre Mailboxnummer ein, gefolgt von { $terminator }.
        [pin] Geben Sie Ihre PIN ein, gefolgt von { $terminator }. { voice-menu-back.tts }
        [retry] Anmeldung fehlgeschlagen. Mailboxnummer eingeben, dann { $terminator }.
        [menu] { $voice ->
                [shown] Nachrichten: 1. Nachricht hinterlassen: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Anruf ins Funknetz: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Ansagen: 4.
               *[hidden] { "" }
            } Schließen Sie mit { $terminator } ab.
        [folders] Posteingang: 1. Gespeichert: 2. { voice-menu-back.tts }
        [inbox] 1 abspielen, 2 weiter, 3 speichern, 4 löschen. { voice-menu-back.tts }
        [empty] Keine weiteren Nachrichten. { voice-menu-back.tts }
        [destination] Mailboxnummer des Empfängers eingeben, dann { $terminator }. { voice-menu-back.tts }
        [record-rf] Zum Aufnehmen Sendetaste gedrückt halten. Zum Beenden loslassen. { voice-menu-back.tts }
        [record-phone] Nach dem Ton sprechen. Zum Beenden { $terminator }. { voice-menu-back.tts }
        [review] Aufnahme bereit. 1 abspielen, 2 neu aufnehmen, 3 zum { $review_action ->
                [send] Senden
               *[save] Speichern
            }. { voice-menu-back.tts }
        [saved] Gespeichert.
        [full] Der Nachrichtenspeicher ist voll.
        [interval] Intervall in Minuten eingeben, gefolgt von { $terminator }. { voice-menu-back.tts }
        [announcement] Neue Ansage: 0. Vorhandene Ansagen: 1. { voice-menu-back.tts }
       *[unavailable] Vorgang nicht verfügbar.
        }
    .morse = { $state ->
        [mailbox] Geben Sie Ihre Mailboxnummer ein, gefolgt von { $terminator }.
        [pin] Geben Sie Ihre PIN ein, gefolgt von { $terminator }. { voice-menu-back.morse }
        [retry] Anmeldung fehlgeschlagen. Mailboxnummer eingeben, dann { $terminator }.
        [menu] { $voice ->
                [shown] Nachrichten: 1. Nachricht hinterlassen: 2.
               *[hidden] { "" }
            } { $phone ->
                [shown] Anruf ins Funknetz: 3.
               *[hidden] { "" }
            } { $announcement ->
                [shown] Ansagen: 4.
               *[hidden] { "" }
            } Schliessen Sie mit { $terminator } ab.
        [folders] Posteingang: 1. Gespeichert: 2. { voice-menu-back.morse }
        [inbox] 1 abspielen, 2 weiter, 3 speichern, 4 loeschen. { voice-menu-back.morse }
        [empty] Keine weiteren Nachrichten. { voice-menu-back.morse }
        [destination] Mailboxnummer des Empfaengers eingeben, dann { $terminator }. { voice-menu-back.morse }
        [record-rf] Zum Aufnehmen Sendetaste gedrueckt halten. Zum Beenden loslassen. { voice-menu-back.morse }
        [record-phone] Nach dem Ton sprechen. Zum Beenden { $terminator }. { voice-menu-back.morse }
        [review] Aufnahme bereit. 1 abspielen, 2 neu aufnehmen, 3 zum { $review_action ->
                [send] Senden
               *[save] Speichern
            }. { voice-menu-back.morse }
        [saved] Gespeichert.
        [full] Der Nachrichtenspeicher ist voll.
        [interval] Intervall in Minuten eingeben, gefolgt von { $terminator }. { voice-menu-back.morse }
        [announcement] Neue Ansage: 0. Vorhandene Ansagen: 1. { voice-menu-back.morse }
       *[unavailable] Vorgang nicht verfuegbar.
        }

voice-menu-back =
    .text = { voice-menu-back.tts }
    .tts = Zurück: { $back } null, gefolgt von { $terminator }.
    .morse = Zurueck: { $back } null, gefolgt von { $terminator }.

voice-unread =
    .text = { voice-unread.tts }
    .tts = { $count ->
        [one] { $callsign } hat eine neue Nachricht.
       *[other] { $callsign } hat { $count } neue Nachrichten.
        }
    .morse = { $count ->
        [one] { $callsign } hat eine neue Nachricht.
       *[other] { $callsign } hat { $count } neue Nachrichten.
        }

voice-announcement-choice =
    .text = { voice-announcement-choice.tts }
    .tts = { $name }. Weiter: 1. Intervall: 2. Neu aufnehmen: 3. { voice-menu-back.tts }
    .morse = { $name }. Weiter: 1. Intervall: 2. Neu aufnehmen: 3. { voice-menu-back.morse }
