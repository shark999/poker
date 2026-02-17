# PT4StatsViewer (C# / WPF) — v0.2.5

Piccola app desktop (Windows) che si collega al PostgreSQL di PokerTracker 4 (PT4), permette di scegliere un player e mostra il grafico **Net Won (cumulativo) in BB**, più le linee **Showdown** e **Non-Showdown**, con unità selezionabili (BB / € / $).

## Requisiti
- Windows 10/11
- Visual Studio 2022 **oppure** .NET SDK 8
- Accesso al DB PostgreSQL usato da PT4 (host/porta/db/user/password)

Dipendenze NuGet:
- Npgsql (driver PostgreSQL)
- OxyPlot.Wpf (chart)

## Avvio rapido (Visual Studio)
1. Apri `PT4StatsViewerCSharp.sln`
2. Restore dei pacchetti NuGet (automatico)
3. Avvia (F5)

## Avvio rapido (CLI)
```bash
cd PT4StatsViewerCSharp
 dotnet restore
 dotnet run --project PT4StatsViewer/PT4StatsViewer.csproj
```

## Come usarlo
1. Compila i campi di connessione:
   - Host: di solito `localhost`
   - Port: di solito `5432`
   - Database: **il nome del DB PT4** (lo vedi in PT4 → Database Management)
   - User/Password: credenziali del tuo PostgreSQL
2. Clicca **Connect**
3. Seleziona un **Player**
4. Clicca **Load graph**

### Note / Limitazioni
- Supporta **solo cash game** (usa le tabelle `cash_hand_player_statistics`, `cash_hand_summary`, `cash_limit`).
- La size del big blind viene letta da `cash_limit.amt_bb` (se manca per qualche hand, puoi forzare **BB override**).
- Net won per hand:
  - se nel DB esiste una colonna tipo `*net*won*` in `cash_hand_player_statistics`, usa quella;
  - altrimenti usa fallback: `amt_won`.

### Novità (v0.2.5)

- Fix compilazione export CSV (aggiunti `using System.Text; using System.IO;` ecc.)
- Tab "By position": aggiunta riga vuota + riga **TOT** in tabella (totali VPIP/PFR allineati alle colonne)
- Tab "By position": esportazione tabella in **CSV** (include riga vuota e TOT)

### Novità (v0.2.3)
- Fix crash all'avvio: il filtro data non attiva più eventi durante il parsing XAML (SelectionChanged viene collegato dopo InitializeComponent).
- Password di default: `dbpass` (modificabile)
- Filtro date per grafico e stats hand-level: Today (default), All dates, This Year, This Month, Yesterday, Since, Before, Between

## Roadmap immediata
- Checkbox: includi tornei (tabella tournament equivalente)
- Filtri: date range / limit / stake / site
- Statistiche aggregate (VPIP/PFR/3B/WTSD/WSD/WWSF ecc.)
- Esportazione CSV + screenshot grafico
