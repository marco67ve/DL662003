' ============================================================
' TEST6603.BAS
' Turni notturni secondo il D.Lgs. 66/2003
' Test per verificare che turni di almeno 7 ore coprano almeno
' 3 ore nella fascia 00:005:00
' ============================================================

' INPUT:
'   F = orario di ingresso (in giorni frazionali, es. 22:00 = 22/24)
'   G = orario di uscita   (idem)
'   H = durata del turno   [=RESTO(Gr-Fr; 1) * 24]
'
' OUTPUT:
'   1 = OK (almeno 7 ore totali e almeno 3 ore nella fascia 005)
'   0 = NO
'
' Logica booleana equivalente alla formula Excel:
' =SE(E(Hr>=7; O(E(Fr<=1/24;Gr>=4/24); E(Fr<=2/24;Gr>=5/24); E(Fr>G;Gr>=3/24); E(Fr>Gr;Fr<=2/24)));1;0)
'
' IF H >= 7 THEN
'     IF (F <= 1/24 AND G >= 4/24) OR _  ' Copre 00-03
'        (F <= 2/24 AND G >= 5/24) OR _  ' Copre 02-05
'        (F > G AND G >= 3/24) OR _      ' Turno oltre mezzanotte, copre 00-03
'        (F > G AND F <= 2/24) THEN      ' Turno oltre mezzanotte, copre 02-05
'         PRINT 1                        ' OK
'     ELSE
'         PRINT 0                        ' NO
'     END IF
' ELSE
'     PRINT 0                            ' NO (meno di 7 ore totali)
' END IF

' -------------------------------------
' Ciclando sui 1440 minuti delle 24 ore
' -------------------------------------

OPEN "TEST6603.DAT" FOR OUTPUT AS #1

H = 7          ' ore del turno (come Hr nel foglio)
Hmin = 7 * 60  ' 420 minuti

FOR Fmin = 0 TO 1439 STEP 15 ' step 10 per testare a piacere
    
    ' Orario di inizio in frazione di giorno (come Fr)
    F = Fmin / 1440

    ' Orario di fine "mod 24h" in frazione di giorno (come Gr)
    Gmin = (Fmin + Hmin) MOD 1440
    G = Gmin / 1440

    ' --------------------------------------------------------
    ' Formula booleana identica a:
    ' =SE(E(Hr>=7;
    '   O(
    '     E(Fr <= 1/24; Gr >= 4/24);
    '     E(Fr <= 2/24; Gr >= 5/24);
    '     E(Fr > Gr; Gr >= 3/24);
    '     E(Fr > Gr; Fr <= 2/24)
    '   )
    ' ));1;0)
    ' --------------------------------------------------------

    IF H >= 7 THEN
        IF (F <= 1 / 24 AND G >= 4 / 24) OR (F <= 2 / 24 AND G >= 5 / 24) OR (F > G AND G >= 3 / 24) OR (F > G AND F <= 2 / 24) THEN
            Notturno = 1
        ELSE
            Notturno = 0
        END IF
    ELSE
        Notturno = 0
    END IF

    ' ----------------------
    ' Stampa risultato HH:MM
    ' ----------------------
    Fh = INT(Fmin / 60)
    Fm = Fmin MOD 60

    Gh = INT(Gmin / 60)
    Gm = Gmin MOD 60

    PRINT #1, USING "##:##"; Fh; Fm;
    PRINT #1, " " + CHR$(26) + " ";
    PRINT #1, USING "##:##"; Gh; Gm;
    PRINT #1, "  Notturno ="; Notturno

NEXT Fmin

END
