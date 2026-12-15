# SecDebDroneOS

<p align="center">
  <img src="docs/banner.png" alt="SecDebDroneOS" width="100%">
</p>

Distribuzione GNU/Linux live basata su **Debian 13 "trixie"**, ideata da Fabio Carletti aka Ryuw orientata al lavoro con droni e sistemi UAV: analisi dei log di volo, simulazione SITL, collegamento ai flight controller, strumenti di rete e di sicurezza.

*Read this page in [English](README.en.md).*

**Versione:** 0.1.0 "Icarus" — architettura `amd64`

---

## Scarica

Le immagini pronte sono nella pagina [Releases](https://github.com/fabiocarlettiryuw/secdebdroneos/releases/latest). L'ISO supera i 2 GB, quindi e' divisa in parti: scarica tutte le `part*` e il file `.sha256`, poi ricomponi e verifica:

    cat secdebdroneos-0.1.0-amd64.iso.part* > secdebdroneos-0.1.0-amd64.iso
    sha256sum -c secdebdroneos-0.1.0-amd64.iso.sha256

## Cos'è

Un'immagine ISO ibrida avviabile da USB o da macchina virtuale, con desktop XFCE in italiano e installatore grafico Calamares. Pensata per avere su una chiavetta un ambiente già pronto per intervenire su un drone, senza installare nulla.

Si avvia come **live**, con utente `pilot` senza password, oppure si installa su disco.

## Perché esiste

Chi lavora sui droni sta a cavallo di due mondi che raramente si parlano. Da una parte la telemetria, i log di volo, i firmware dei flight controller. Dall'altra le reti, i protocolli e la loro sicurezza, il mercato dei droni cresce sia in italia che all'estero.

I due mondi si toccano più di quanto sembri. MAVLink nasce senza autenticazione né cifratura. I collegamenti radio viaggiano in chiaro. Le stazioni di terra girano spesso su macchine condivise con tutto il resto del lavoro, con le porte seriali aperte a chiunque passi di lì. Un incidente di volo e un incidente di sicurezza, davanti a un log, si somigliano parecchio.

SecDebDroneOS mette gli strumenti dei due mondi sulla stessa chiavetta: leggere un `.ulg` di PX4 e, nello stesso ambiente, catturare il traffico del collegamento che lo ha prodotto. Senza installare niente, senza portarsi dietro il portatile di lavoro, senza lasciare tracce sulla macchina ospite.

## A chi serve

- A chi opera con i droni e vuole un ambiente già pronto per collegarsi, diagnosticare e aggiornare in campo
- A chi analizza un volo dopo che qualcosa è andato storto, e ha bisogno sia dei log sia del traffico
- A chi tiene corsi e ha bisogno che nei portatatili le persone partano dallo stesso identico sistema
- A chi studia la sicurezza dei protocolli UAV e preferisce un ambiente effimero a una macchina sporca

Gli strumenti di analisi di rete inclusi vanno usati su sistemi propri o su sistemi per i quali si è ricevuta un'autorizzazione scritta. La distribuzione non cambia questo principio, lo dà per scontato.

## Caratteristiche

- Debian 13, kernel e firmware non liberi inclusi
- Desktop XFCE leggero, lingua italiana, tastiera `it`, fuso orario `Europe/Rome`
- Avvio UEFI con Secure Boot (shim firmato) e avvio BIOS legacy
- Installatore grafico Calamares
- Regole udev per i flight controller più diffusi
- SSH presente ma **disattivato** all'avvio, senza chiavi host preinstallate

## Cosa c'è dentro

**Volo e telemetria**

| Strumento | Uso |
|---|---|
| MAVProxy, pymavlink | console MAVLink, script di telemetria |
| pyulog | lettura dei log `.ulg` di PX4 (`ulog_info`, `ulog2csv`, `ulog_params`) |
| QGroundControl | stazione di terra |
| dronecan | bus DroneCAN/UAVCAN |
| can-utils, i2c-tools | diagnostica dei bus |
| dfu-util, openocd, stlink-tools | flash dei microcontrollori |
| gpsbabel, gdal-bin | conversione tracce e dati geografici |

**Rete e sicurezza**

nmap, wireshark, rkhunter, openssh-server (disattivato)

**Sistema e produttività**

LibreOffice completo, VLC, Audacity, GParted, 7zip, cmatrix

**Compilazione PX4**

cmake, ninja-build, le dipendenze Python e un JRE, per costruire e far girare la simulazione SITL.

## Comandi propri della distro

| Comando | Cosa fa |
|---|---|
| `sddo-check` | stato dell'ambiente: strumenti presenti, dispositivi collegati |
| `sddo-ssh-enable` | genera le chiavi host e avvia SSH, solo quando serve |
| `sddo-sitl-setup` | scarica PX4-Autopilot e avvia la simulazione SITL con jMAVSim |
| `sddo-sfondo` | riapplica lo sfondo del desktop |

Gli strumenti Python UAV vivono in un ambiente virtuale in `/opt/uav-venv`, con i collegamenti già in `PATH`.

## Dispositivi riconosciuti

Le regole udev creano nomi stabili per i flight controller:

| Collegamento | Hardware |
|---|---|
| `/dev/pixhawk` | Pixhawk e cloni |
| `/dev/ardupilot` | schede ArduPilot |
| `/dev/cubepilot` | CubePilot |
| `/dev/sikradio` | radio telemetriche SiK |

L'utente `pilot` è già nel gruppo `dialout`, quindi le porte seriali sono accessibili senza `sudo`. `brltty` è disattivato sugli adattatori CH340 e CP210x, che altrimenti se li prende lui.

## Requisiti

**Per usare la live:** 6 GB di RAM, avvio da USB o da VM. Per la simulazione SITL servono almeno 8 GB e qualche core.

**Per costruire l'immagine:** Debian con Docker, 25 GB liberi, una connessione decente. La prima build scarica circa 2,5 GB di pacchetti; le successive usano la cache.

## Come si costruisce

    git clone https://github.com/fabiocarlettiryuw/secdebdroneos.git
    cd secdebdroneos
    ./build.sh

La build gira dentro un container `debian:trixie` con live-build, così l'ambiente è sempre lo stesso. Dura dai 20 ai 50 minuti secondo la connessione.

Altre modalità:

    ./build.sh --native   # senza Docker, serve live-build sulla macchina
    ./build.sh --clean    # ripulisce gli artefatti mantenendo la cache dei pacchetti

Il risultato è `secdebdroneos-0.1.0-amd64.iso` nella radice del progetto.

Il file `config.env` raccoglie nome, versione, utente e mirror: modificare quello, non i singoli hook.

## Come si prova

    # su una chiavetta USB (ATTENZIONE: cancella il disco indicato)
    sudo dd if=secdebdroneos-0.1.0-amd64.iso of=/dev/sdX bs=4M status=progress oflag=sync

    # oppure in VirtualBox: 4 GB di RAM, EFI attivo, controller grafico VBoxSVGA

## Problemi noti

- PlotJuggler non è pacchettizzato in Debian 13: va installato a mano come AppImage.
- FlightPlot non viene scaricato dagli hook, il progetto non pubblica più un `.jar` pronto.
- Il ramo stable di DebIan non ha repository con alcuni programmi orientati ai droni. 
- L'immagine supera i 2 GB, quindi nelle release di GitHub arriva divisa in parti.

Per ricomporre un'immagine divisa:

    cat secdebdroneos-0.1.0-amd64.iso.part* > secdebdroneos-0.1.0-amd64.iso
    sha256sum -c secdebdroneos-0.1.0-amd64.iso.sha256

## In programma per la 0.2.0

Debian Testing con driver più aggiornati, strumenti SDR e radiofrequenza, tema Plymouth completo, branding di Calamares, riduzione del peso dell'immagine, PlotJuggler incluso, action riferite per digest maggiori strumenti di cybersecurity e tool di digital forensic.

## Licenza

GPL-3.0. I pacchetti Debian inclusi mantengono le proprie licenze.
