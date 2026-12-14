# SecDebDroneOS

Distribuzione GNU/Linux live basata su **Debian 13 "trixie"**, orientata al lavoro con droni e sistemi UAV: analisi dei log di volo, simulazione SITL, collegamento ai flight controller, strumenti di rete e di sicurezza.

**Versione:** 0.1.0 "Icarus" — architettura `amd64`

---

## Cos'è

Un'immagine ISO ibrida avviabile da USB o da macchina virtuale, con desktop XFCE in italiano e installatore grafico Calamares. Pensata per avere su una chiavetta un ambiente già pronto per intervenire su un drone, senza installare nulla.

Si avvia come **live**, con utente `pilot` senza password, oppure si installa su disco.

## Caratteristiche

- Debian 13 "trixie", kernel e firmware non liberi inclusi
- Desktop XFCE, lingua italiana, tastiera `it`, fuso orario `Europe/Rome`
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

**Per usare la live:** 4 GB di RAM, avvio da USB o da VM. Per la simulazione SITL servono almeno 8 GB e qualche core.

**Per costruire l'immagine:** Debian o Ubuntu con Docker, 25 GB liberi, una connessione decente. La prima build scarica circa 2,5 GB di pacchetti; le successive usano la cache.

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
- Il tema Plymouth mostra il logo della distro ma conserva ancora lo sfondo di Debian.
- L'immagine supera i 2 GB, quindi nelle release di GitHub arriva divisa in parti.

Per ricomporre un'immagine divisa:

    cat secdebdroneos-0.1.0-amd64.iso.part* > secdebdroneos-0.1.0-amd64.iso
    sha256sum -c secdebdroneos-0.1.0-amd64.iso.sha256

## In programma per la 0.2.0

Strumenti SDR e radiofrequenza, tema Plymouth completo, branding di Calamares, riduzione del peso dell'immagine, PlotJuggler incluso, action riferite per digest.

## Licenza

GPL-3.0. I pacchetti Debian inclusi mantengono le proprie licenze.
