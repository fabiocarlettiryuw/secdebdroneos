# Diario delle modifiche

Il formato segue [Keep a Changelog](https://keepachangelog.com/it/1.1.0/).

## [0.1.0] "Icarus" — 2026-12-14

Prima versione pubblica.

### Aggiunto

- Immagine live ibrida Debian 13 "trixie" per `amd64`, avviabile in UEFI (con Secure Boot) e in BIOS legacy
- Desktop XFCE con lingua italiana, tastiera `it` e fuso orario `Europe/Rome` già impostati
- Installatore grafico Calamares, con regione e fuso preselezionati
- Strumenti di volo: MAVProxy, pymavlink, pyulog, dronecan, QGroundControl
- Catena per la simulazione PX4 SITL e lo script `sddo-sitl-setup`
- Strumenti di rete e sicurezza: nmap, wireshark, rkhunter
- Produttività: LibreOffice completo, VLC, Audacity, GParted, 7zip, cmatrix
- Flash e diagnostica: dfu-util, openocd, stlink-tools, can-utils, i2c-tools, gpsbabel, gdal-bin
- Regole udev per Pixhawk, ArduPilot, CubePilot e radio SiK
- Comandi `sddo-check`, `sddo-ssh-enable`, `sddo-sfondo`
- Schermata di avvio GRUB e sfondo del desktop a tema droni
- Tema Plymouth con il logo della distro
- Costruzione riproducibile dentro container Docker

### Scelte di sicurezza

- SSH installato ma disattivato all'avvio; nessuna chiave host preinstallata nell'immagine, si generano al primo `sddo-ssh-enable`
- Accesso `root` via SSH negato, password vuote negate, tre tentativi di autenticazione, 30 secondi di tolleranza
- `brltty` disattivato sugli adattatori seriali USB, che altrimenti ne impedisce l'uso

### Non incluso

- PlotJuggler, assente dagli archivi Debian 13
- FlightPlot, il progetto non pubblica più un archivio pronto
- Strumenti SDR e radiofrequenza, rimandati alla 0.2.0
