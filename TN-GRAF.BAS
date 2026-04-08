' TN-GRAF.BAS
' Turno notturno grafico

DEFDBL A-Z

LOCATE 1

INPUT "Orario di inizio: ore, minuti"; ore1, min1
IF ore1 >= 0 AND ore1 <= 24 THEN ore1 = INT(ore1) ELSE ore1 = 0
IF min1 >= 0 AND min1 <= 59 THEN min1 = INT(min1) ELSE min1 = 0
min1 = min1 - min1 MOD 15

INPUT "Orario di fine:   ore, minuti"; ore2, min2
IF ore2 >= 0 AND ore2 <= 24 THEN ore2 = INT(ore2) ELSE ore2 = 0
IF min2 >= 0 AND min2 <= 59 THEN min2 = INT(min2) ELSE min2 = 0
min2 = min2 - min2 MOD 15

xOre1 = ore1 * 24
xMin1 = min1 / 60 * 24
xOre2 = ore2 * 24
xMin2 = min2 / 60 * 24

CLS
SCREEN 12
LOCATE 10
PRINT USING "Inizio turno = ##:##"; ore1; min1
PRINT USING "Fine turno   = ##:##"; ore2; min2

inizio = ore1 * 60 + min1 ' inizio in minuti
fine = ore2 * 60 + min2   ' fine in minuti

' Barra fascia notturna
LINE (0, 5)-(5 * 24, 45), 1, BF

IF inizio > fine THEN
    H = (1440 + (fine - inizio)) / 60
    LINE (xOre1 + xMin1, 10)-(576, 40), 2, BF
    LINE (xOre2 + xMin2, 10)-(0, 40), 2, BF
ELSE
    H = (fine - inizio) / 60
    LINE (xOre1 + xMin1, 10)-(xOre2 + xMin2, 40), 12, BF
END IF

' Barra giornata frazionata in 24 ore
LINE (0, 0)-(576, 50), 15, B
FOR x = 0 TO 576 STEP 24
    LINE (x, 0)-(x, 50)
NEXT

PRINT USING "Ore: ##.##"; H

IF H >= 7 THEN
     F = inizio / 1440
     G = fine / 1440
     IF (F <= 1 / 24 AND G >= 4 / 24) THEN tn = 1: tn$ = "00-03"
     IF (F <= 2 / 24 AND G >= 5 / 24) THEN tn = 1: tn$ = "02-05"
     IF (F > G AND G >= 3 / 24) THEN tn = 1: tn$ = "00-03"
     IF (F > G AND F <= 2 / 24) THEN tn = 1: tn$ = "02-05"
     IF tn THEN
         PRINT "TURNO NOTTURNO"
         PRINT "Prima fascia valida: "; tn$
     ELSE
         PRINT "FUORI FASCE NOTTURNE"
         PRINT "FASCE MINIME:"
         PRINT "00:00-03:00+"
         PRINT "02:00-05:00+"
     END IF
 ELSE
     PRINT "Meno di 7 ore = TURNO NON NOTTURNO"
 END IF


