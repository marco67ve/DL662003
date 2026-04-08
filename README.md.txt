# 📘 README.md — *Turni Notturni secondo D.Lgs. 66/2003*  
*(Marco da Venezia — 2003 → 2026)*

## 🧭 Descrizione generale
Questa cartella contiene due piccoli programmi in BASIC scritti nel 2003 (e rimasti invariati), creati per **verificare la correttezza di una formula Excel** utilizzata per determinare se un turno di lavoro rientra nella definizione di *lavoro notturno* secondo il **D.Lgs. 66/2003**, normativa tuttora valida.

La legge stabilisce che un turno è considerato *notturno* se:

- dura **almeno 7 ore**,  
- e copre **almeno 3 ore** nella fascia **00:00–05:00**.

Excel non gestisce bene i casi che attraversano la mezzanotte, quindi è stato necessario verificare la formula con un controllo indipendente in BASIC.

Questi programmi rappresentano un esempio di **verifica esaustiva**, **calcolo orario robusto** e **visualizzazione grafica** in stile anni ’90.

---

## 🧮 Formula Excel originale

Per calcolare la durata del turno (anche oltre la mezzanotte):

```
=RESTO(G4-F4; 1) * 24
```

Per verificare se è notturno:

```
=SE(
  E(
    H4>=7;
    O(
      E(F4<=1/24; G4>=4/24);
      E(F4<=2/24; G4>=5/24);
      E(F4>G4;   G4>=3/24);
      E(F4>G4;   F4<=2/24)
    )
  );
  1;
  0
)
```

---

## 🧪 1. TEST6603.BAS — Verifica esaustiva (1440 casi)

Questo programma:

- enumera **tutti i 1440 minuti** della giornata  
- genera turni di durata fissa (7 ore)  
- calcola in BASIC se il turno è notturno  
- confronta il risultato con la logica della formula Excel  
- salva tutto in un file `TEST6603.DAT`

È un esempio di **test completo**, senza scorciatoie, scritto per garantire che la formula Excel fosse corretta in *tutti* i casi, compresi quelli che attraversano la mezzanotte.

### Caratteristiche
- BASIC puro  
- nessuna dipendenza esterna  
- verifica logica booleana equivalente alla formula Excel  
- output leggibile in formato HH:MM → HH:MM  
- utile come riferimento per chiunque debba implementare la stessa normativa

---

## 🎨 2. TN-GRAF.BAS — Visualizzazione grafica del turno

Versione grafica in `SCREEN 12` che:

- chiede orario di inizio e fine  
- normalizza i minuti a step di 15  
- disegna la fascia notturna (00–05)  
- disegna il turno come barra colorata  
- calcola la durata  
- verifica se è notturno  
- indica quale fascia minima è stata coperta (00–03 o 02–05)

È un piccolo strumento visivo che permette di **vedere** immediatamente se un turno rientra nella normativa.

### Caratteristiche
- grafica VGA 640×480  
- barra oraria da 24 ore  
- evidenziazione della fascia notturna  
- calcolo automatico della durata  
- verifica normativa  
- messaggi chiari e immediati

---

## 🗂 File inclusi
- `TEST6603.BAS` — test esaustivo della formula  
- `TN-GRAF.BAS` — visualizzazione grafica del turno  
- `README.md` — questo documento  

---

## 📜 Licenza
Software didattico libero.  
Puoi usarlo, studiarlo, modificarlo e adattarlo a sistemi moderni.

---

## 📝 Note storiche
- Scritto nel 2003 per verificare una formula Excel utilizzata in ambito lavorativo.  
- La normativa D.Lgs. 66/2003 è tuttora valida.  
- I programmi sono rimasti invariati come testimonianza del metodo di verifica dell’epoca.  
- Pubblicati nel 2026 come parte del “museo digitale” dei programmi storici.

---
