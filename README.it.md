# ESP32 TERMINAL

### Un nuovo modo per controllare il tuo ESP32, senza doverlo riprogrammare ogni volta.

**ESP32 TERMINAL** è un ambiente di controllo seriale per Microsoft Windows, progettato per semplificare lo sviluppo, il collaudo e l'automazione dei progetti basati su ESP32.

Invia comandi al tuo microcontrollore direttamente da una console personalizzata, esegui script Batch automatizzati, controlla circuiti elettronici e trasforma il tuo computer nel cervello logico dei tuoi progetti.

Non sarà più necessario ricompilare e caricare continuamente il firmware ogni volta che vorrai modificare il comportamento del tuo dispositivo.

[![Windows 10](https://img.shields.io/badge/Windows-10-0078D6?logo=windows)](https://www.microsoft.com/windows)
[![Windows 11](https://img.shields.io/badge/Windows-11-0078D6?logo=windows)](https://www.microsoft.com/windows)
[![Linguaggio](https://img.shields.io/badge/Linguaggio-Italiano-green)](#)
[![Piattaforma](https://img.shields.io/badge/Piattaforma-ESP32-E7352C?logo=espressif)](https://www.espressif.com/)
[![Interfaccia](https://img.shields.io/badge/Interfaccia-Windows%20Batch-black)](#)
[![Comunicazione](https://img.shields.io/badge/Comunicazione-Seriale-orange)](#)

---

## Indice

- [1. Introduzione](#1-introduzione)
- [2. Come funziona](#2-come-funziona)
- [3. Caratteristiche principali](#3-caratteristiche-principali)
- [4. Requisiti](#4-requisiti)
- [5. Download](#5-download)
- [6. Installazione](#6-installazione)
- [7. Preparazione dell'ESP32](#7-preparazione-dellesp32)
- [8. Primo avvio](#8-primo-avvio)
- [9. Utilizzare ESP32 TERMINAL](#9-utilizzare-esp32-terminal)
- [10. Comandi disponibili](#10-comandi-disponibili)
- [11. Comandi binari](#11-comandi-binari)
- [12. Esecuzione dei programmi Batch](#12-esecuzione-dei-programmi-batch)
- [13. Programmi inclusi](#13-programmi-inclusi)
- [14. Personalizzare ESP32 TERMINAL](#14-personalizzare-esp32-terminal)
- [15. SERIAL TRANSMITTER](#15-serial-transmitter)
- [16. Parametri di SERIAL TRANSMITTER](#16-parametri-di-serial-transmitter)
- [17. Utilizzare TX negli script Batch](#17-utilizzare-tx-negli-script-batch)
- [18. Codici di uscita](#18-codici-di-uscita)
- [19. Gestione dei ritardi](#19-gestione-dei-ritardi)
- [20. Limitazioni della comunicazione seriale](#20-limitazioni-della-comunicazione-seriale)
- [21. Risoluzione dei problemi](#21-risoluzione-dei-problemi)
- [22. Struttura del progetto](#22-struttura-del-progetto)
- [23. Sviluppo e personalizzazione](#23-sviluppo-e-personalizzazione)
- [24. Licenza](#24-licenza)
- [25. Autore e crediti](#25-autore-e-crediti)

---

## 1. Introduzione

Quando si lavora con i microcontrollori, spesso ci si ritrova a ripetere sempre le stesse operazioni: modificare il codice sorgente, compilare lo sketch, caricare il firmware e verificare il funzionamento dell'hardware.

Questa procedura è assolutamente normale durante lo sviluppo, ma può diventare inutilmente dispendiosa quando si desidera semplicemente modificare lo stato di un'uscita, attivare un relè oppure effettuare un semplice test elettronico.

**ESP32 TERMINAL propone un approccio differente.**

Invece di modificare continuamente il firmware, puoi programmare il tuo ESP32 una sola volta e successivamente controllarlo inviando semplici comandi seriali dal computer.

Il computer si occuperà delle operazioni logiche, mentre l'ESP32 eseguirà le istruzioni ricevute.

Questo sistema apre la strada a numerose possibilità.

Ad esempio, potrai:

- Accendere e spegnere LED.
- Controllare relè e circuiti elettronici.
- Eseguire sequenze di comandi.
- Automatizzare i test hardware.
- Monitorare l'esistenza di file e cartelle.
- Attivare dispositivi elettronici sulla base di determinate condizioni.
- Creare script Batch personalizzati per interagire con l'hardware.
- Realizzare sistemi di notifica utilizzando LED, cicalini e display.
- Integrare l'ESP32 nelle automazioni già presenti sul tuo computer.

Le possibilità dipendono principalmente dal firmware installato sull'ESP32 e dai comandi che quest'ultimo è in grado di interpretare.

### Un modo diverso di concepire i microcontrollori

**Approccio tradizionale:**

1. Modificare il firmware.
2. Compilare lo sketch.
3. Caricare il firmware.
4. Testare il circuito.
5. Ripetere l'intera procedura ogni volta che si desidera apportare una modifica.

**Con ESP32 TERMINAL:**

1. Caricare il firmware una sola volta.
2. Inviare comandi quando necessario.
3. Automatizzare le operazioni utilizzando script Batch.

**Il computer gestisce la logica. L'ESP32 gestisce l'hardware.**

---

## 2. Come funziona

ESP32 TERMINAL è composto principalmente da due applicativi:

**ESP32 TERMINAL**

Una console interattiva per Windows che consente di inviare manualmente comandi al microcontrollore oppure di eseguire programmi automatizzati.

**SERIAL TRANSMITTER (TX)**

Un'utilità a riga di comando responsabile della comunicazione seriale. Accetta parametri e trasmette istruzioni alla porta seriale selezionata.

SERIAL TRANSMITTER rappresenta il cuore del progetto. Può essere utilizzato anche indipendentemente da ESP32 TERMINAL e non è limitato ai dispositivi ESP32.

### Architettura del sistema

```mermaid
flowchart TD
    A["Computer Windows"] --> B["ESP32 TERMINAL"]
    A --> C["Script Batch personalizzati"]
    B --> D["SERIAL TRANSMITTER"]
    C --> D
    D --> E["Comunicazione seriale USB"]
    E --> F["ESP32"]
    F --> G["LED"]
    F --> H["Relè"]
    F --> I["Circuiti elettronici"]
    F --> J["Altri dispositivi compatibili"]
```

La comunicazione avviene attraverso una connessione USB, utilizzando l'interfaccia seriale disponibile sulla scheda ESP32.

Il software non richiede una connessione di rete, Wi-Fi o Bluetooth.

### I due componenti principali

| Componente | Funzione |
|---|---|
| ESP32 TERMINAL.BAT | Console seriale interattiva |
| TX.BAT | Trasmettitore seriale a riga di comando |
| millisleep.exe | Utilità per la gestione dei ritardi in millisecondi |
| PROGRAMS | Raccolta di programmi Batch di esempio |
| led_board.ino | Firmware ESP32 di esempio |

---

## 3. Caratteristiche principali

### Console seriale interattiva

Invia comandi direttamente al tuo ESP32 attraverso un'interfaccia testuale semplice e intuitiva.

### Autocompletamento dei comandi

Utilizza il tasto `TAB` per navigare fra i comandi e i programmi disponibili.

### Cronologia dei comandi

Utilizza la freccia `SU` per richiamare l'ultimo comando eseguito.

### Configurazione automatica della porta seriale

Configura la porta seriale e il baud rate durante la procedura iniziale.

### Rilevamento delle porte seriali

Individua le porte seriali disponibili attraverso la funzione di rilevamento.

### Automazione tramite Batch

Esegui script Windows Batch personalizzati per controllare automaticamente il tuo hardware.

### Esecuzione singola e continua

Avvia un programma una sola volta oppure eseguilo ripetutamente.

### Utilità indipendente da riga di comando

Utilizza SERIAL TRANSMITTER direttamente dal Prompt dei comandi di Windows oppure integralo nei tuoi script Batch.

### Registrazione e diagnostica

Utilizza i parametri disponibili per generare registri delle trasmissioni e visualizzare informazioni dettagliate sull'esecuzione.

### Interfaccia personalizzabile

Adatta il terminale al firmware che hai sviluppato e definisci i comandi disponibili attraverso l'autocompletamento.

---

## 4. Requisiti

### Hardware

- Una scheda di sviluppo ESP32.
- Un cavo USB compatibile con la scheda.
- Un computer Windows.
- Componenti elettronici compatibili con i pin GPIO utilizzati dal firmware.

Per replicare il progetto dimostrativo incluso nella repository avrai inoltre bisogno di:

- Un LED verde.
- Un LED giallo.
- Un LED rosso.
- Tre resistenze di limitazione della corrente.

### Software

| Software | Funzione |
|---|---|
| Microsoft Windows 10 | Sistema operativo |
| Microsoft Windows 11 | Sistema operativo |
| Arduino IDE 2.x | Sviluppo e caricamento del firmware |
| Supporto ESP32 per Arduino IDE | Compilazione e programmazione dell'ESP32 |

**Importante:** ESP32 TERMINAL è un'applicazione sviluppata utilizzando Windows Batch. Non è progettata per essere eseguita nativamente su Linux o macOS.

---

## 5. Download

Puoi scaricare l'ultima versione direttamente da GitHub:

**[SCARICA ESP32 TERMINAL](https://github.com/IlFavolosoMondodiLeo/ESP32-TERMINAL)**

In alternativa, puoi scaricare l'intera repository in formato ZIP:

[Scarica l'ultima versione della repository](https://github.com/IlFavolosoMondodiLeo/ESP32-TERMINAL/archive/refs/heads/main.zip)

Prima di procedere, estrai il contenuto dell'archivio.

---

## 6. Installazione

Dopo aver estratto l'archivio, troverai la seguente struttura:

```text
ESP32-TERMINAL-main/
│
├── ESP32 TERMINAL/
│   │
│   ├── TX.BAT
│   ├── ESP32 TERMINAL.BAT
│   ├── HELP.TXT
│   └── millisleep.exe
│
├── PROGRAMS/
│   │
│   ├── ALARM.BAT
│   ├── BINARY NUMBERS.BAT
│   ├── IF EXIST FILE.BAT
│   ├── TEST.BAT
│   ├── UTF-8 (OPERATING SYSTEM DETECT).BAT
│   └── UTF-8.BAT
│
├── led_board.ino
│
└── README.md
```

### Installazione di SERIAL TRANSMITTER

SERIAL TRANSMITTER è composto da due file:

- `TX.BAT`
- `millisleep.exe`

Entrambi sono necessari per il corretto funzionamento della trasmissione seriale.

Per rendere TX disponibile da qualsiasi finestra del Prompt dei comandi, copia oppure sposta entrambi i file nella directory:

```text
C:\Windows\System32
```

Potrebbero essere necessari i privilegi di amministratore.

In alternativa, puoi mantenere entrambi i file nella directory dell'applicazione, purché siano accessibili all'ambiente di esecuzione utilizzato.

**Importante:** non eliminare `TX.BAT` o `millisleep.exe`. Entrambi sono necessari per il funzionamento del componente di trasmissione seriale.

### Avvio di ESP32 TERMINAL

Una volta completata l'installazione, entra nella directory:

```text
ESP32 TERMINAL/
```

Esegui il file:

```text
ESP32 TERMINAL.BAT
```

L'applicazione avvierà la procedura di inizializzazione.

Prima di procedere, dovrai preparare il tuo ESP32.

---

## 7. Preparazione dell'ESP32

Per poter utilizzare ESP32 TERMINAL è necessario caricare sul microcontrollore un firmware in grado di ricevere e interpretare i comandi seriali.

All'interno della repository troverai uno sketch Arduino di esempio:

```text
led_board.ino
```

Questo firmware consente di controllare tre LED attraverso semplici comandi testuali.

### 7.1 Collegamento dei componenti

Collega i componenti rispettando la seguente configurazione:

| Componente | GPIO ESP32 |
|---|---:|
| LED verde | GPIO 18 |
| LED giallo | GPIO 19 |
| LED rosso | GPIO 21 |

Ogni LED deve essere collegato in serie a una resistenza di limitazione della corrente.

Il valore della resistenza deve essere scelto sulla base delle caratteristiche del LED e dei requisiti elettrici del circuito.

**Non collegare mai un LED direttamente a un pin GPIO senza un'adeguata limitazione della corrente.**

### 7.2 Schema elettrico

Inserisci qui lo schema dei collegamenti:

```text
docs/images/led-board-wiring.png
```

Immagine consigliata:

`![Schema di collegamento dei LED all'ESP32](docs/images/led-board-wiring.png)`

### 7.3 Installazione di Arduino IDE

Scarica Arduino IDE dal sito ufficiale:

https://www.arduino.cc/en/software

Installa il supporto per le schede ESP32, qualora non fosse già disponibile.

Apri il file:

```text
led_board.ino
```

Se Arduino IDE ti chiede se desideri creare un nuovo sketch a partire dal file selezionato, conferma l'operazione.

### 7.4 Selezione della scheda ESP32

Apri il menu:

```text
Strumenti → Scheda
```

Seleziona la scheda ESP32 appropriata.

Per il progetto dimostrativo è stata utilizzata la seguente configurazione:

```text
DOIT ESP32 DEVKIT V1
```

Successivamente, seleziona la porta seriale associata al tuo microcontrollore.

Ad esempio:

```text
Strumenti → Porta → COM3
```

La porta COM potrebbe essere differente nel tuo computer.

### 7.5 Caricamento del firmware

Lo sketch di esempio utilizza una velocità di comunicazione pari a:

```text
115200 baud
```

Carica il firmware sul tuo ESP32.

Una volta completata la programmazione, il microcontrollore sarà pronto a ricevere comandi seriali.

Durante l'inizializzazione verrà inoltre trasmesso il seguente messaggio:

```text
READY TO RECEIVE COMMANDS
```

A questo punto puoi chiudere Arduino IDE.

**Importante:** chiudi Arduino IDE e qualsiasi altra applicazione che utilizza la porta seriale prima di avviare ESP32 TERMINAL. Generalmente una porta seriale non può essere utilizzata contemporaneamente da più applicazioni.

---

## 8. Primo avvio

Esegui il file:

```text
ESP32 TERMINAL.BAT
```

Durante il primo avvio, l'applicazione ti chiederà di configurare la connessione seriale.

### 8.1 Selezione della porta seriale

Specifica la porta COM associata al tuo ESP32.

Ad esempio:

```text
COM3
```

Premi `INVIO` per confermare.

### 8.2 Selezione del baud rate

Specifica la velocità di comunicazione:

```text
115200
```

Premi `INVIO`.

**Ricorda:** il baud rate configurato in ESP32 TERMINAL deve corrispondere a quello utilizzato dal firmware.

### 8.3 Configurazione predefinita

Se non vengono specificati valori differenti, ESP32 TERMINAL utilizza:

| Parametro | Valore predefinito |
|---|---|
| Porta seriale | COM3 |
| Baud rate | 115200 |

La configurazione viene salvata all'interno del file:

```text
CONFIGURATION.BAT
```

La procedura di inizializzazione viene normalmente eseguita soltanto durante il primo avvio oppure quando la porta seriale precedentemente configurata non è più disponibile.

Per ripetere la configurazione, chiudi l'applicazione ed elimina:

```text
CONFIGURATION.BAT
```

Riavvia ESP32 TERMINAL per configurare nuovamente la connessione.

### 8.4 Interfaccia principale

Una volta completata l'inizializzazione, il programma mostrerà un riepilogo della configurazione.

Premi un tasto qualsiasi per accedere all'interfaccia principale.

Screenshot consigliati:

```text
docs/images/terminal-configuration.png
docs/images/terminal-main-screen.png
```

---

## 9. Utilizzare ESP32 TERMINAL

L'interfaccia principale consente di inviare comandi direttamente al tuo ESP32.

Puoi digitare manualmente le istruzioni oppure utilizzare la funzione di autocompletamento.

### 9.1 Autocompletamento dei comandi

Premi:

```text
TAB
```

per navigare fra i comandi disponibili.

Quando viene visualizzato il comando desiderato, premi `INVIO` per eseguirlo.

### 9.2 Cronologia dei comandi

Premi:

```text
FRECCIA SU
```

per richiamare l'ultimo comando eseguito.

Questa funzione è particolarmente utile quando devi effettuare test ripetitivi.

### 9.3 Invio del primo comando

Digita:

```text
all_led_on
```

Premi `INVIO`.

Tutti e tre i LED dovrebbero accendersi.

Adesso digita:

```text
all_led_off
```

I LED dovrebbero spegnersi.

Congratulazioni! Hai stabilito correttamente una comunicazione fra il tuo computer e l'ESP32.

### 9.4 Esempi di comandi

Prova a utilizzare le seguenti istruzioni:

```text
green_led_on
yellow_led_on
red_led_on
```

Puoi anche modificare lo stato dei singoli LED utilizzando:

```text
green_led_toggle
yellow_led_toggle
red_led_toggle
```

Oppure controllare contemporaneamente tutti e tre i componenti:

```text
all_led_on
all_led_off
all_led_toggle
all_led_blink
```

---

## 10. Comandi disponibili

Il firmware di esempio incluso nella repository supporta i seguenti comandi.

### Controllo dei singoli LED

| Comando | Descrizione |
|---|---|
| `green_led_on` | Accende il LED verde |
| `green_led_off` | Spegne il LED verde |
| `green_led_toggle` | Inverte lo stato del LED verde |
| `green_led_blink` | Fa lampeggiare il LED verde |
| `yellow_led_on` | Accende il LED giallo |
| `yellow_led_off` | Spegne il LED giallo |
| `yellow_led_toggle` | Inverte lo stato del LED giallo |
| `yellow_led_blink` | Fa lampeggiare il LED giallo |
| `red_led_on` | Accende il LED rosso |
| `red_led_off` | Spegne il LED rosso |
| `red_led_toggle` | Inverte lo stato del LED rosso |
| `red_led_blink` | Fa lampeggiare il LED rosso |

### Controllo simultaneo dei LED

| Comando | Descrizione |
|---|---|
| `all_led_on` | Accende tutti i LED |
| `all_led_off` | Spegne tutti i LED |
| `all_led_toggle` | Inverte lo stato di tutti i LED |
| `all_led_blink` | Fa lampeggiare contemporaneamente tutti i LED |

### Comandi binari

| Comando | Verde | Giallo | Rosso |
|---|:---:|:---:|:---:|
| `000` | SPENTO | SPENTO | SPENTO |
| `001` | SPENTO | SPENTO | ACCESO |
| `010` | SPENTO | ACCESO | SPENTO |
| `011` | SPENTO | ACCESO | ACCESO |
| `100` | ACCESO | SPENTO | SPENTO |
| `101` | ACCESO | SPENTO | ACCESO |
| `110` | ACCESO | ACCESO | SPENTO |
| `111` | ACCESO | ACCESO | ACCESO |

### Comando delay

Il firmware di esempio riconosce anche:

```text
delay 250
```

Quando viene elaborato direttamente dal firmware, questo comando introduce un ritardo di 250 millisecondi.

Quando utilizzi SERIAL TRANSMITTER, invece, i ritardi richiesti vengono gestiti direttamente dal computer.

Per ulteriori informazioni consulta la sezione [Gestione dei ritardi](#19-gestione-dei-ritardi).

**Nota:** i comandi elencati appartengono al firmware dimostrativo. Puoi sviluppare uno sketch completamente differente, implementando il set di istruzioni più adatto al tuo progetto.

---

## 11. Comandi binari

Una caratteristica interessante del firmware di esempio è la possibilità di controllare contemporaneamente tutti e tre i LED utilizzando una singola istruzione binaria.

Ad esempio:

```text
111
```

Accende tutti e tre i LED.

La rappresentazione binaria segue questo ordine:

```text
VERDE GIALLO ROSSO
```

Ogni cifra rappresenta lo stato del LED corrispondente:

- `0` = SPENTO
- `1` = ACCESO

Questo sistema può essere utile quando è necessario aggiornare contemporaneamente lo stato di più uscite.

Ad esempio, possiamo confrontare due differenti modalità operative.

**Utilizzando più comandi testuali:**

```text
green_led_on
yellow_led_on
red_led_on
```

**Utilizzando un singolo comando binario:**

```text
111
```

Entrambe le procedure producono lo stesso risultato finale, ma la seconda richiede una sola trasmissione seriale.

Questa caratteristica può risultare particolarmente utile durante l'esecuzione di operazioni ripetitive.

---

## 12. Esecuzione dei programmi Batch

ESP32 TERMINAL non si limita alla trasmissione manuale di singoli comandi.

Una delle caratteristiche più interessanti del progetto è la possibilità di eseguire programmi Windows Batch personalizzati.

Questi programmi vengono memorizzati all'interno della directory:

```text
PROGRAMS/
```

Puoi modificare gli esempi inclusi oppure creare nuove applicazioni.

### 12.1 ONCE

Il comando `ONCE` consente di eseguire un programma selezionato una sola volta.

Digita:

```text
ONCE
```

L'applicazione mostrerà l'elenco dei programmi disponibili.

Utilizza `TAB` per navigare fra le varie opzioni.

Premi `INVIO` per eseguire il programma selezionato.

Al termine dell'esecuzione, ESP32 TERMINAL tornerà all'interfaccia principale.

### 12.2 LOOP

Il comando `LOOP` consente di eseguire continuamente un programma selezionato.

Digita:

```text
LOOP
```

Seleziona il programma desiderato e premi `INVIO`.

Il programma verrà eseguito ripetutamente fino alla chiusura di ESP32 TERMINAL.

**Importante:** i programmi eseguiti attraverso LOOP non dovrebbero contenere cicli permanenti interni, a meno che tale comportamento non sia espressamente desiderato. Sarà ESP32 TERMINAL a occuparsi della ripetizione del programma selezionato.

### 12.3 Differenze fra ONCE e LOOP

| Caratteristica | ONCE | LOOP |
|---|---|---|
| Esegue il programma selezionato | Sì | Sì |
| Ripete automaticamente l'esecuzione | No | Sì |
| Ritorna all'interfaccia principale | Sì | No |
| Consente il monitoraggio continuo | No | Sì |

---

## 13. Programmi inclusi

La repository contiene alcuni programmi Batch di esempio, sviluppati per mostrare concretamente le possibilità offerte da ESP32 TERMINAL.

### 13.1 ALARM.BAT

Una semplice applicazione che simula il funzionamento di una sveglia.

Il programma confronta la data e l'ora correnti con quelle impostate dall'utente.

Quando viene raggiunto il momento stabilito, il LED verde si accende.

In caso contrario, rimane acceso il LED rosso.

L'esempio può essere facilmente modificato per attivare un relè, un cicalino o qualsiasi altro dispositivo elettronico.

#### Configurazione

Apri `ALARM.BAT` e modifica le seguenti variabili:

```bat
SET DAY_ALARM=06

SET MONTH_ALARM=12

SET YEAR_ALARM=2026

SET HOURS_ALARM=09

SET MINUTES_ALARM=10
```

Specifica la data e l'ora desiderate.

#### Intervallo di controllo

Puoi anche personalizzare il ritardo fra un controllo e quello successivo:

```bat
SET DELAY=250
```

Il valore è espresso in millisecondi e deve essere compreso fra 0 e 60000.

Utilizzando valori più bassi, i controlli saranno più frequenti. Utilizzando valori più alti, si ridurrà la frequenza di esecuzione.

**Possibili applicazioni:**

- Attivazione programmata di relè.
- Sveglie elettroniche.
- Illuminazione automatica.
- Gestione temporizzata di circuiti elettronici.

### 13.2 BINARY NUMBERS.BAT

Questo programma dimostra come utilizzare i comandi binari per controllare più uscite.

Viene confrontata l'esecuzione di diversi comandi testuali con quella di una singola istruzione binaria.

Ad esempio, per accendere tutti e tre i LED puoi utilizzare:

```text
green_led_on
yellow_led_on
red_led_on
```

In alternativa, puoi trasmettere:

```text
111
```

Il risultato è identico, ma viene effettuata una sola trasmissione.

### 13.3 IF EXIST FILE.BAT

Questo programma dimostra come Windows possa interagire con l'hardware.

Il funzionamento è molto semplice: viene verificata continuamente l'esistenza di un determinato file.

Se il file esiste, si accende il LED verde.

Se il file non esiste, si accende il LED rosso.

#### Configurazione

Apri `IF EXIST FILE.BAT` e specifica il percorso del file da monitorare:

```bat
SET FILE=C:\TEMP\TEST.TXT
```

Crea la directory e il file, se necessario.

Avvia il programma utilizzando:

```text
LOOP
```

Adesso prova a rinominare oppure eliminare il file.

I LED segnaleranno automaticamente la presenza o l'assenza del documento.

**Importante:** specifica il percorso senza racchiuderlo fra virgolette, anche quando contiene uno o più spazi.

#### Intervallo di scansione

Puoi personalizzare il ritardo fra un controllo e il successivo:

```bat
SET DELAY=0
```

### 13.4 TEST.BAT

Una semplice applicazione di test, utile per iniziare a prendere confidenza con lo sviluppo dei programmi Batch personalizzati.

Rappresenta un punto di partenza per realizzare nuove applicazioni.

### 13.5 UTF-8 (OPERATING SYSTEM DETECT).BAT

Questo programma dimostra come sia possibile attivare i LED in sequenza, mostrando contemporaneamente una rappresentazione grafica all'interno della console Windows.

Gli indicatori grafici possono essere ingranditi tenendo premuto `CTRL` e scorrendo verso l'alto con la rotellina del mouse.

I caratteri utilizzati per rappresentare i LED variano in funzione del sistema operativo rilevato.

**Importante:** la rappresentazione grafica viene generata dal programma Batch. Non fornisce un riscontro effettivo dello stato fisico dei LED.

### 13.6 UTF-8.BAT

È simile al programma precedente, ma utilizza sempre gli stessi caratteri, indipendentemente dal sistema operativo in uso.

È stato sviluppato principalmente per Microsoft Windows 11.

Su altri sistemi alcuni caratteri potrebbero non essere visualizzati correttamente.

---

## 14. Personalizzare ESP32 TERMINAL

ESP32 TERMINAL può essere adattato per funzionare con firmware personalizzati e set di comandi differenti da quelli inclusi nello sketch dimostrativo.

Questa possibilità è particolarmente utile quando il tuo progetto ESP32 utilizza istruzioni specifiche.

### 14.1 Attivare la modalità personalizzata

Apri il file:

```text
ESP32 TERMINAL.BAT
```

Individua la seguente variabile:

```bat
SET CUSTOM=NO
```

Modificala come segue:

```bat
SET CUSTOM=YES
```

### 14.2 Configurare i comandi disponibili

Prima di avviare nuovamente l'applicazione, entra nella directory:

```text
COMMANDS/
```

Elimina i file esistenti.

Crea un nuovo file vuoto per ogni comando che desideri rendere disponibile attraverso l'autocompletamento.

Ad esempio:

```text
COMMANDS/
│
├── MOTOR_FORWARD
├── MOTOR_BACKWARD
├── MOTOR_STOP
├── LIGHTS_ON
├── LIGHTS_OFF
└── SENSOR_READ
```

I nomi dei file rappresentano i comandi che verranno proposti premendo `TAB`.

### 14.3 Modificare HELP.TXT

Apri il file:

```text
HELP.TXT
```

Sostituisci l'elenco dei comandi esistenti con le tue istruzioni e le relative descrizioni.

Ad esempio:

```text
MOTOR_FORWARD    Muove il motore in avanti.
MOTOR_BACKWARD   Muove il motore all'indietro.
MOTOR_STOP       Arresta il motore.
LIGHTS_ON        Accende le luci.
LIGHTS_OFF       Spegne le luci.
SENSOR_READ      Legge i dati dei sensori.
```

Salva il file.

Riavvia ESP32 TERMINAL.

I nuovi comandi dovrebbero essere disponibili attraverso la funzione di autocompletamento.

**Importante:** creare un comando nella directory COMMANDS non significa implementarne automaticamente la funzionalità. Anche il firmware ESP32 deve riconoscere e gestire correttamente l'istruzione trasmessa.

---

## 15. SERIAL TRANSMITTER

SERIAL TRANSMITTER rappresenta il componente centrale dell'intero progetto.

È un'utilità a riga di comando progettata per trasmettere istruzioni attraverso una porta seriale.

A differenza di ESP32 TERMINAL, non richiede un'interfaccia interattiva.

Puoi utilizzarlo direttamente dal Prompt dei comandi di Windows oppure integrarlo nei tuoi script Batch.

Questa caratteristica lo rende particolarmente interessante per l'automazione.

Ad esempio, puoi sviluppare uno script Batch che:

- Verifica l'esistenza di un file.
- Controlla se un server è raggiungibile.
- Monitora una directory specifica.
- Verifica il contenuto di una chiave di registro.
- Controlla l'ora corrente.
- Esegue un'applicazione.
- Invia un comando all'ESP32 sulla base del risultato ottenuto.

Il microcontrollore eseguirà quindi l'operazione hardware corrispondente.

### Utilizzo di base

Apri il Prompt dei comandi di Windows e digita:

```bat
TX all_led_on
```

Il comando verrà trasmesso alla porta seriale configurata.

### Visualizzare i parametri disponibili

Digita:

```bat
TX
```

Oppure:

```bat
TX /H
```

Verranno visualizzate le informazioni relative ai parametri disponibili.

### Configurazione della porta seriale

Prima di trasmettere comandi è necessario configurare la connessione seriale.

Ad esempio:

```bat
TX /C COM3 115200
```

Questo comando configura la porta COM3 a 115200 baud.

La configurazione viene salvata per le esecuzioni successive.

Normalmente non sarà necessario ripetere questa operazione, a meno che tu non voglia utilizzare una porta seriale differente oppure ripristinare la configurazione.

### Configurazione predefinita

In assenza di una configurazione precedente, SERIAL TRANSMITTER utilizza:

| Parametro | Valore predefinito |
|---|---|
| Porta seriale | COM1 |
| Baud rate | 115200 |

**Nota:** questa configurazione è specifica di SERIAL TRANSMITTER. ESP32 TERMINAL utilizza una propria procedura iniziale e, per impostazione predefinita, configura COM3 a 115200 baud.

---

## 16. Parametri di SERIAL TRANSMITTER

SERIAL TRANSMITTER supporta diversi parametri da riga di comando.

| Parametro | Descrizione | Esempio |
|---|---|---|
| Nessuno | Modalità di trasmissione normale | `TX all_led_blink` |
| `/C` | Configura la porta seriale e il baud rate | `TX /C COM3 115200` |
| `/D` | Mostra le porte seriali rilevate | `TX /D` |
| `/H` | Visualizza la guida | `TX /H` |
| `/L` | Attiva la creazione di un log | `TX /L all_led_blink` |
| `/Q` | Modalità silenziosa, senza output ordinario | `TX /Q all_led_blink` |
| `/S` | Visualizza la configurazione corrente | `TX /S` |
| `/V` | Modalità dettagliata | `TX /V all_led_blink` |

### /C — Configurazione

Configura la porta seriale e la velocità di comunicazione.

Esempio:

```bat
TX /C COM3 115200
```

### /D — Rilevamento delle porte seriali

Mostra le porte seriali rilevate dall'applicazione.

Esempio:

```bat
TX /D
```

### /H — Guida

Visualizza i parametri disponibili e le istruzioni di utilizzo.

Esempio:

```bat
TX /H
```

### /L — Registrazione

Attiva la creazione di un log delle trasmissioni.

Esempio:

```bat
TX /L all_led_blink
```

Questa opzione è utile quando desideri conservare una registrazione delle operazioni eseguite.

### /Q — Modalità silenziosa

Esegue il comando senza mostrare il normale output dell'applicazione.

Esempio:

```bat
TX /Q all_led_blink
```

Questa modalità è particolarmente utile quando SERIAL TRANSMITTER viene utilizzato all'interno di script automatizzati.

### /S — Visualizzazione della configurazione

Mostra i parametri di comunicazione seriale attualmente configurati.

Esempio:

```bat
TX /S
```

### /V — Modalità dettagliata

Visualizza informazioni aggiuntive durante l'esecuzione del comando.

Esempio:

```bat
TX /V all_led_blink
```

Questa modalità è utile per individuare problemi di comunicazione seriale e analizzare i tempi di esecuzione.

---

## 17. Utilizzare TX negli script Batch

Uno degli aspetti più interessanti di SERIAL TRANSMITTER è la possibilità di integrarlo in altri programmi Windows Batch.

Puoi utilizzare il comando `TX` direttamente all'interno dei tuoi file `.BAT`.

Esiste però un dettaglio importante.

**Quando richiami TX da un altro script Batch, devi utilizzare il comando CALL.**

### Utilizzo corretto

```bat
CALL TX all_led_on
```

### Utilizzo non corretto

```bat
TX all_led_on
```

Senza `CALL`, il controllo potrebbe non ritornare allo script Batch chiamante al termine dell'esecuzione di TX.

### Esempio: controllo sequenziale dei LED

```bat
@ECHO OFF

CALL TX green_led_on

CALL TX yellow_led_on

CALL TX red_led_on

CALL TX all_led_off

PAUSE
```

### Esempio: controllo condizionale dell'hardware

```bat
@ECHO OFF

IF EXIST "C:\TEMP\TEST.TXT" (

    CALL TX green_led_on

) ELSE (

    CALL TX red_led_on

)

PAUSE
```

Questo script verifica l'esistenza di un file.

Se il file viene trovato, si accende il LED verde.

In caso contrario, si accende il LED rosso.

### Esempio: esecuzione silenziosa

```bat
@ECHO OFF

CALL TX /Q all_led_on

CALL TX /Q delay 1000

CALL TX /Q all_led_off
```

Questo esempio accende tutti i LED, attende un secondo e successivamente li spegne.

Il ritardo viene gestito dal computer anziché dall'ESP32.

### Esempio: automazione continua

```bat
@ECHO OFF

:LOOP

IF EXIST "C:\TEMP\TEST.TXT" (

    CALL TX /Q green_led_on

) ELSE (

    CALL TX /Q red_led_on

)

CALL TX /Q delay 1000

GOTO LOOP
```

Questo script verifica l'esistenza del file ogni secondo e aggiorna lo stato dei LED di conseguenza.

---

## 18. Codici di uscita

Al termine dell'esecuzione, SERIAL TRANSMITTER restituisce un valore ERRORLEVEL.

Questi valori possono essere utilizzati per implementare la gestione degli errori all'interno dei tuoi script Batch.

| ERRORLEVEL | Descrizione |
|---:|---|
| 0 | Istruzione completata correttamente |
| 1 | Porta seriale non trovata |

### Esempio: verifica del risultato

```bat
@ECHO OFF

CALL TX all_led_on

IF ERRORLEVEL 1 (

    ECHO ERRORE PORTA SERIALE

) ELSE (

    ECHO COMANDO ESEGUITO CORRETTAMENTE

)

PAUSE
```

**Importante:** verifica ERRORLEVEL immediatamente dopo l'esecuzione di TX, prima che un altro comando possa modificarne il valore.

---

## 19. Gestione dei ritardi

La gestione dei tempi è un aspetto importante nell'automazione hardware.

Quando vengono trasmessi più comandi consecutivamente, l'ESP32 deve avere il tempo necessario per elaborare ciascuna istruzione prima di ricevere quella successiva.

Per questo motivo SERIAL TRANSMITTER gestisce direttamente sul computer i ritardi richiesti dall'utente.

### Perché i ritardi vengono gestiti dal computer?

Immagina di voler trasmettere i seguenti comandi:

```text
green_led_on
delay 1000
red_led_on
```

Se il ritardo venisse gestito esclusivamente dall'ESP32, il microcontrollore potrebbe rimanere occupato durante l'attesa, mentre il computer continuerebbe a trasmettere le istruzioni successive.

Questo potrebbe provocare la ricezione dei comandi in momenti non previsti e generare comportamenti imprevedibili.

Per evitare questo problema, SERIAL TRANSMITTER elabora localmente il ritardo utilizzando:

```text
millisleep.exe
```

Il computer attende l'intervallo richiesto prima di trasmettere l'istruzione successiva.

In questo modo l'ESP32 rimane disponibile per ricevere i comandi successivi.

### Esempio

```bat
CALL TX green_led_on

CALL TX delay 1000

CALL TX red_led_on
```

La sequenza è la seguente:

1. Si accende il LED verde.
2. Il computer attende circa 1000 millisecondi.
3. Si accende il LED rosso.

### Tempi di esecuzione e ritardi aggiuntivi

La comunicazione seriale e l'esecuzione dei comandi introducono inevitabilmente ulteriori ritardi.

Durante lo sviluppo sono state effettuate alcune prove utilizzando 100 esecuzioni consecutive del comando `delay 0`.

I risultati osservati sono stati i seguenti:

| Misurazione | Valore rilevato |
|---|---:|
| Ritardo minimo | 130 ms |
| Ritardo medio | 242 ms |
| Ritardo mediano | 250 ms |
| Ritardo massimo | 320 ms |

Questi valori rappresentano misurazioni sperimentali ottenute in uno specifico ambiente di test e non costituiscono garanzie sulle prestazioni del software.

Il tempo di esecuzione dipende da diversi fattori, fra cui:

- Hardware del computer.
- Pianificazione dei processi di Windows.
- Esecuzione degli script Batch.
- Tempi di comunicazione seriale.
- Implementazione di `millisleep.exe`.

Di conseguenza, i ritardi intenzionali molto brevi potrebbero risultare inferiori al normale tempo di esecuzione del software.

**Importante:** ESP32 TERMINAL e SERIAL TRANSMITTER sono progettati per il controllo e l'automazione hardware di uso generale. Non sono sistemi di controllo real-time e non devono essere utilizzati quando sono necessarie garanzie di precisione temporale.

---

## 20. Limitazioni della comunicazione seriale

SERIAL TRANSMITTER è stato progettato principalmente come strumento di trasmissione.

Sebbene il firmware di esempio dell'ESP32 possa inviare messaggi al computer attraverso la comunicazione seriale, l'applicazione attuale non dispone di un'interfaccia interattiva completa per ricevere e visualizzare continuamente i dati.

Ad esempio, l'ESP32 potrebbe trasmettere:

```text
GREEN LED ON
```

ma SERIAL TRANSMITTER non funziona come un vero e proprio monitor seriale bidirezionale.

Questa distinzione è importante.

Il computer può inviare istruzioni al microcontrollore, ma l'architettura attuale del software non fornisce un riscontro continuo sullo stato effettivo dell'hardware.

Ad esempio, uno script potrebbe trasmettere:

```text
green_led_on
```

e visualizzare un indicatore grafico corrispondente.

Tuttavia, quell'indicatore rappresenta il comando trasmesso dal computer e non una misurazione verificata dello stato fisico del LED.

Questo aspetto è particolarmente importante quando si sviluppano applicazioni di monitoraggio.

---

## 21. Risoluzione dei problemi

### ESP32 TERMINAL non rileva la porta seriale

**Possibili cause:**

- L'ESP32 è scollegato.
- Il cavo USB non supporta la trasmissione dei dati.
- Manca il driver necessario per il convertitore USB-seriale.
- Un'altra applicazione sta utilizzando la porta seriale.
- La porta COM configurata non è corretta.

**Soluzioni:**

1. Verifica il collegamento USB.
2. Apri Gestione dispositivi di Windows.
3. Individua la porta COM associata all'ESP32.
4. Chiudi Arduino IDE e le altre applicazioni seriali.
5. Se necessario, ripeti la configurazione di ESP32 TERMINAL.

### I comandi vengono trasmessi ma l'ESP32 non risponde

Verifica che:

- Il firmware sia stato caricato correttamente.
- La porta COM selezionata sia quella giusta.
- Il baud rate corrisponda a quello configurato nel firmware.
- L'ESP32 sia alimentato correttamente.
- Il firmware riconosca il comando trasmesso.

Per il firmware dimostrativo la velocità di comunicazione è:

```text
115200
```

### I LED non si accendono

Controlla:

- La polarità dei LED.
- Le resistenze di limitazione della corrente.
- I collegamenti GPIO.
- L'alimentazione dell'ESP32.
- La configurazione del firmware.

Assicurati che i LED siano collegati ai pin corretti:

```text
VERDE  = GPIO 18
GIALLO = GPIO 19
ROSSO  = GPIO 21
```

### TX non viene riconosciuto

Se Windows comunica che `TX` non è riconosciuto come comando interno o esterno, verifica che:

```text
TX.BAT
```

si trovi in una directory inclusa nella variabile d'ambiente PATH di Windows.

Puoi utilizzare:

```text
C:\Windows\System32
```

come descritto nella procedura di installazione.

### millisleep.exe non viene trovato

Assicurati che `millisleep.exe` sia disponibile nella posizione prevista da TX.

Questo eseguibile è necessario per la gestione dei ritardi locali.

### Il terminale visualizza caratteri errati

La visualizzazione dei caratteri dipende dall'ambiente della console Windows e dalla relativa tabella codici.

Puoi provare a utilizzare:

```bat
CHCP 65001
```

per selezionare la codifica UTF-8.

Gli esempi UTF-8 inclusi nella repository mostrano inoltre differenti approcci alla gestione dei caratteri nella console.

### È necessario ripristinare la configurazione

Chiudi ESP32 TERMINAL ed elimina:

```text
CONFIGURATION.BAT
```

Riavvia l'applicazione per ripetere la procedura iniziale.

Per SERIAL TRANSMITTER, la configurazione persistente viene salvata all'interno della directory:

```text
%TEMP%\TX
```

Eliminando questa directory verranno ripristinate le impostazioni predefinite di TX.

---

## 22. Struttura del progetto

La repository contiene i seguenti componenti:

```text
ESP32-TERMINAL/
│
├── ESP32 TERMINAL/
│   │
│   ├── ESP32 TERMINAL.BAT
│   │
│   ├── TX.BAT
│   │
│   ├── HELP.TXT
│   │
│   └── millisleep.exe
│
├── PROGRAMS/
│   │
│   ├── ALARM.BAT
│   │
│   ├── BINARY NUMBERS.BAT
│   │
│   ├── IF EXIST FILE.BAT
│   │
│   ├── TEST.BAT
│   │
│   ├── UTF-8 (OPERATING SYSTEM DETECT).BAT
│   │
│   └── UTF-8.BAT
│
├── docs/
│   │
│   └── images/
│
├── led_board.ino
│
└── README.md
```

### File principali

| File | Descrizione |
|---|---|
| ESP32 TERMINAL.BAT | Applicazione interattiva principale |
| TX.BAT | Utilità per la trasmissione seriale |
| HELP.TXT | Descrizioni dei comandi |
| millisleep.exe | Utilità per i ritardi in millisecondi |
| led_board.ino | Firmware ESP32 di esempio |
| PROGRAMS/ | Raccolta di applicazioni Batch dimostrative |

---

## 23. Sviluppo e personalizzazione

ESP32 TERMINAL è stato sviluppato utilizzando Windows Batch scripting.

Anche SERIAL TRANSMITTER utilizza Windows Batch e un eseguibile dedicato alla gestione dei ritardi in millisecondi.

Il progetto è stato concepito per essere leggero e facilmente personalizzabile.

Gli sviluppatori sono invitati a sperimentare con il software e ad adattarlo ai propri progetti elettronici.

### Possibili applicazioni

L'architettura del progetto può essere estesa per supportare numerose tipologie di dispositivi.

Ad esempio:

| Applicazione | Possibile implementazione |
|---|---|
| Sistema di notifica LED | Uscite GPIO |
| Controllo di relè | Moduli relè |
| Allarme elettronico | Cicalino e uscite digitali |
| Monitoraggio dei file | Windows Batch + ESP32 |
| Monitoraggio della rete | Ping + ESP32 |
| Notifiche di sistema | Automazioni Windows + LED |
| Monitoraggio dei sensori | Estensioni del firmware ESP32 |
| Controllo di display | Moduli OLED o LCD |
| Esperimenti di domotica | ESP32 e componenti elettronici compatibili |

L'unico requisito fondamentale è che il firmware sia in grado di riconoscere ed eseguire correttamente i comandi trasmessi dal computer.

### Contribuire al progetto

Suggerimenti, miglioramenti e nuovi programmi di esempio sono benvenuti.

Se sviluppi un'applicazione Batch interessante e compatibile con ESP32 TERMINAL, puoi condividerla attraverso la repository.

Sono particolarmente utili contributi relativi a:

- Nuovi programmi di esempio.
- Miglioramenti del firmware.
- Nuove applicazioni hardware.
- Segnalazioni di bug.
- Miglioramenti alla documentazione.
- Suggerimenti per aumentare la compatibilità.

---

## 24. Licenza

ESP32 TERMINAL e SERIAL TRANSMITTER sono distribuiti con licenza:

**Creative Commons Attribuzione - Non commerciale - Condividi allo stesso modo 4.0 Internazionale (CC BY-NC-SA 4.0).**

La licenza consente di condividere e modificare il materiale, nel rispetto delle condizioni previste.

In particolare:

- **Attribuzione:** è necessario riconoscere la paternità dell'opera e indicare la provenienza.
- **Non commerciale:** non è consentito utilizzare il materiale per finalità commerciali.
- **Condividi allo stesso modo:** le eventuali opere derivate devono essere distribuite con la stessa licenza.

Per consultare il testo completo della licenza:

https://creativecommons.org/licenses/by-nc-sa/4.0/deed.it

Per ulteriori informazioni consulta anche l'articolo originale:

[ESP32 TERMINAL – Il Favoloso Mondo di Leo](https://ilfavolosomondodileo.wordpress.com/2026/12/08/esp32-terminal-un-nuovo-modo-per-programmare-un-esp32/)

---

## 25. Autore e crediti

**ESP32 TERMINAL** è un progetto indipendente sviluppato da **Leonardo Pumo**.

Nasce con l'obiettivo di semplificare l'interazione fra computer Windows e microcontrollori, offrendo un'alternativa pratica alla continua modifica e programmazione del firmware durante lo sviluppo di circuiti elettronici.

Il progetto fa parte delle attività pubblicate su:

### Il Favoloso Mondo di Leo

Un blog dedicato alla tecnologia e alla sperimentazione, con particolare attenzione a:

- Informatica e programmazione.
- Elettronica e sistemi embedded.
- Robotica e progetti maker.
- Sicurezza informatica e tecnologia.
- Sviluppo con Raspberry Pi ed ESP32.

**Sito web:**

https://ilfavolosomondodileo.wordpress.com/

**GitHub:**

https://github.com/IlFavolosoMondodiLeo

**Autore:** Leonardo Pumo

---

### Un'ultima riflessione

Un ESP32 è un microcontrollore estremamente versatile, ma le sue potenzialità diventano ancora più interessanti quando viene affiancato dalle risorse di un computer.

ESP32 TERMINAL nasce da un'idea molto semplice:

**Perché riprogrammare continuamente un microcontrollore quando puoi semplicemente inviargli un comando?**

Il computer può valutare condizioni, monitorare file, verificare la disponibilità della rete, eseguire script e prendere decisioni.

L'ESP32 può trasformare queste decisioni in azioni fisiche.

Una semplice connessione USB è sufficiente per mettere in comunicazione questi due mondi.

**Sperimenta. Automatizza. Realizza qualcosa di interessante.**

*Leonardo Pumo — Il Favoloso Mondo di Leo*
