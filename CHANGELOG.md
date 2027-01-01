# Diario delle modifiche

Il formato segue [Keep a Changelog](https://keepachangelog.com/it/1.1.0/).

## [0.2.0] "Daedalus" — 2027-01-01

### Aggiunto

- Analisi forense e recupero dati: suite `forensics-all`, Autopsy, Plaso, Guymager, TestDisk, RegRipper, usbrip e altri
- Pentest: Metasploit (repository ufficiale Rapid7), dronesploit (PyPI), bettercap, zmap, masscan, pocsuite3, ffuf, gobuster, testssl.sh, SploitScan
- Password e hash: John the Ripper, hashcat, Medusa, Ncrack, ophcrack, hashID, CeWL, maskprocessor
- Hardening e anti-malware: Lynis, ClamAV, YARA, chkrootkit, ufw
- Web recon e OSINT: dirsearch, arjun, wfuzz, whatweb, parsero, assetfinder, recon-ng, sublist3r, dnsrecon, altdns, sherlock
- Stress test: siege, slowhttptest, dhcpig, goldeneye
- Windows e Active Directory: impacket, smbmap, ldapdomaindump, FreeRDP 3, rdesktop
- Audit crittografico e SBOM: CryptoLyzer, Syft, Scapy
- Wi-Fi e Bluetooth: wifite, aircrack-ng, reaver, mdk4, btscanner, ubertooth
- RFID e smart card: mfoc, mfcuk, GPShell
- Steganografia: steghide, stegseek, stegsnow
- SDR e radio: SDR++, SDRangel, inspectrum, multimon-ng, readsb
- Radioamatore: fldigi, FreeDV, JS8Call, Dire Wolf, Pat, QLog, CQRLOG, Hamlib, Xastir, CHIRP
- Monitoraggio del sistema: btop, atop, nmon, glances, s-tui, iftop, iotop, ncdu
- Tailscale, dal repository ufficiale del progetto, con il servizio disattivato
- SSH con scambio di chiavi ibrido post-quantistico (ML-KEM), verificato durante la build
- `apt-fast` per scaricare i pacchetti in parallelo, binwalk e crunch
- Guide Debian libere nella cartella `Guide` e giochi da terminale
- Voce memtest86+ nel menu di avvio UEFI

### Cambiato

- Base Debian testing al posto di Debian 13 "trixie"
- Kernel PREEMPT_RT (realtime) per audio e SDR a bassa latenza
- Immagine compressa in zstd, per un avvio più rapido
- Menu di avvio UEFI ridisegnato e in italiano, anche sul sistema installato, nuovo sfondo Circuit e nuovo splash
- Installatore Calamares con nome, logo e schermate di SecDebDroneOS
- Spazio minimo richiesto dall'installatore portato a 25 GB
- XFCE impostato come sessione predefinita del sistema installato

### Corretto

- L'icona di installazione restava sul desktop del sistema installato
- ModemManager non interroga più flight controller e radio di telemetria sulle porte seriali
- `sddo-check` non mostra più un avviso su ModemManager nella riga di MAVProxy

### Non incluso

- radare2 ed ettercap, non installabili da Debian testing al momento della build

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
