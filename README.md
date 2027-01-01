<p align="center">
  <img src="docs/banner.png" alt="SecDebDroneOS" width="100%">
</p>

# SecDebDroneOS

> Distribuzione **Debian live** orientata alla **sicurezza informatica**, con un focus specifico sul mondo dei **droni / UAV**.

## 🎯 Visione

SecDebDroneOS nasce per essere un **punto di riferimento** per chi lavora sulla sicurezza nel mondo UAV. I droni stanno prendendo sempre più piede — logistica, monitoraggio, ispezione industriale, agricoltura, difesa — ma **oggi non esiste una raccolta organica di strumenti** pensata per analizzarne, testarne e metterne in sicurezza l'ecosistema. Questa distribuzione riunisce, in un unico ambiente live pronto all'uso, gli strumenti di sicurezza, analisi forense, radio (SDR) e controllo UAV che normalmente andrebbero cercati, installati e configurati uno a uno.

## 🖼️ Schermate

<p align="center">
  <a href="docs/schermata-menu.png"><img src="docs/schermata-menu.png" alt="Desktop XFCE con il menu Radiantismo aperto" width="49%"></a>
  <a href="docs/schermata-sddo-check.png"><img src="docs/schermata-sddo-check.png" alt="Terminale con il risultato di sddo-check" width="49%"></a>
</p>

## 🆕 Novità della 0.2.0 "Daedalus"

Costruita su **Debian testing** (la 0.1.0 era su Debian stable).

- **Forense e recupero dati:** l'intera suite `forensics-all`, con Autopsy, Plaso, Guymager e TestDisk
- **Pentest:** **Metasploit** (repository ufficiale Rapid7), **dronesploit** (PyPI), bettercap, zmap, pocsuite3
- **Web recon e OSINT, Windows / Active Directory, stress test, audit crittografico e SBOM**
- **Radio:** SDR++, SDRangel e una raccolta per radioamatori, da fldigi a CHIRP
- **Wi-Fi, Bluetooth, RFID** e strumenti per password e hash
- **Accesso remoto:** SSH con scambio di chiavi post-quantistico e **Tailscale** (repository ufficiale), entrambi spenti finché non li accendi
- **Kernel PREEMPT_RT** (realtime) per audio e SDR a bassa latenza
- **Grafica:** sfondo *Circuit*, splash 2027, menu di avvio UEFI in italiano e installatore con grafica propria

L'elenco completo delle modifiche è nel [CHANGELOG](CHANGELOG.md).

## 🧰 Programmi inclusi

> Selezione dei principali strumenti, verificata sulla ISO pubblicata. La lista completa dei 3.034 pacchetti apt è in [`docs/pacchetti-0.2.0.txt`](docs/pacchetti-0.2.0.txt). Il metapacchetto `forensics-all` porta con sé l'intera suite forense ufficiale Debian, qui solo in parte elencata.

### 🚁 Droni / UAV
QGroundControl · MAVProxy · pymavlink · **dronesploit** · dronecan · pyulog (log PX4/ULog) · stlink-tools · OpenOCD · dfu-util · can-utils · i2c-tools · minicom · picocom · gpsd · gpsbabel · gpscorrelate · GDAL · Viking

### 🛰️ SDR / radio
GNU Radio (+ Companion) · SDR++ · SDRangel · HackRF · rtl-sdr · rtl-433 · bladeRF · SoapySDR · inspectrum · multimon-ng · readsb (ADS-B)

### 📻 Radioamatore
fldigi · FreeDV · JS8Call · Dire Wolf · Pat (Winlink) · QLog · CQRLOG · Hamlib (rigctl) · Xastir (APRS) · CHIRP (programmazione ricetrasmettitori) · gpredict (satelliti) · VOACAP (propagazione HF)

### 🔬 Analisi forense e recupero dati
The Sleuth Kit · Autopsy · **Plaso** (timeline) · Guymager · xmount · ewf-tools · afflib-tools · dc3dd · foremost · scalpel · magicrescue · recoverjpeg · TestDisk · PhotoRec · extundelete · ext4magic · ext3grep · fatcat · scrounge-ntfs · ddrescueview · ddrutility · safecopy · recoverdm · myrescue · RegRipper · reglookup · winregfs · creddump7 · GrokEVT · usbrip (cronologia USB) · pff-tools · undbx · pasco · galleta · vinetto · rifiuti2 · readpe · missidentify · aeskeyfind · rsakeyfind · aesfix · memdump · mac-robber · chaosreader · hashdeep · hashrat · ssdeep · ExifTool · exifprobe · time-decode · hexcompare · dislocker (volumi BitLocker)

### 🛡️ Anti-malware e hardening
ClamAV · YARA · chkrootkit · rkhunter · unhide · **Lynis** · AppArmor · ufw · secure-delete · wipe · BleachBit

### 🌐 Rete, web e pentest
**Metasploit Framework** · Nmap (+ ncat) · masscan · zmap · pnscan · nbtscan · ike-scan (VPN IPsec) · braa (SNMP) · Wireshark / tshark · tcpdump · tcpick · ngrep · dsniff · bettercap · sslsplit · ssldump · testssl.sh · sqlmap · ffuf · gobuster · dirb · wfuzz · doona · pocsuite3 · SploitScan (CVE) · Pompem · graudit (audit del codice) · binwalk

### 🔑 Password e hash
John the Ripper · hashcat · Hydra · Medusa · Ncrack · brutespray · hashID · ophcrack · samdump2 · CeWL · crunch · maskprocessor · statsprocessor · bruteforce-luks · bruteforce-wallet · bruteforce-salted-openssl · sucrack · cisco7crack · rephrase

### 🔎 Web recon e OSINT
recon-ng · dirsearch · arjun · whatweb · parsero · assetfinder · sublist3r · dnsrecon · altdns · paramspider · waymore · sherlock · exiflooter

### 💥 Stress test / DoS
siege · slowhttptest · dhcpig · goldeneye

### 🪟 Windows / Active Directory / RDP
impacket · ldapdomaindump · polenum · smbmap · rdesktop · xfreerdp3 (FreeRDP 3)

### 🔐 Audit crittografico e SBOM
CryptoLyzer (TLS/SSH/DNSSEC/IKE) · Syft (SBOM) · Scapy (manipolazione pacchetti)

### 🔒 Accesso remoto e VPN
OpenSSH con scambio di chiavi post-quantistico (ML-KEM) · **Tailscale** — installati ma **spenti**: SSH si attiva con `sddo-ssh-enable`, Tailscale con `sudo systemctl enable --now tailscaled` e poi `sudo tailscale up`.

### 📶 Wi-Fi
wifite · aircrack-ng · reaver · bully · hcxtools · hcxdumptool · hcxkeys · cowpatty · pixiewps · mdk3 · mdk4

### 📡 Bluetooth, RFID e smart card
btscanner · ubertooth (Ubertooth One) · mfoc (MIFARE Classic) · mfcuk (MIFARE Classic) · GPShell

### 🧩 Steganografia e archivi cifrati
steghide · stegseek · stegcracker · stegsnow · snowdrop · fcrackzip · ccrypt

### 📊 Monitoraggio del sistema
btop · htop · atop · nmon · glances · s-tui · iftop · iotop · ncdu · smartmontools · inxi

### 🖥️ Utility e desktop
apt-fast · geany · mousepad · vim · GIMP · Audacity · VLC · mpv · MPlayer · FFmpeg · LibreOffice · Firefox ESR · Chromium · FileZilla · Transmission · uGet · aria2 · GParted · Mintstick (scrittura chiavette) · cryptsetup · stunnel · memtest86+ · xarchiver · unrar-free

## 🎮 Fun

Un po' di svago da terminale (ASCII / ncurses), per staccare tra un log e l'altro: **pacman4console** (Pac-Man), **ninvaders** (Space Invaders), **vitetris** (Tetris) e **cmatrix** (effetto "pioggia" di Matrix).

## ⬇️ Download e ricostruzione dell'ISO

- **ISO intera, pronta da usare:** scaricala da [SourceForge](https://sourceforge.net/projects/secdebdroneos/files/iso-0.2.0/)
- **In più file da 400 MB:** sono nella sezione [Releases](https://github.com/fabiocarlettiryuw/secdebdroneos/releases/latest) di GitHub

L'immagine è la stessa. Se scarichi i file da GitHub, ricomponili con la prima riga; la seconda verifica l'ISO in entrambi i casi:

```bash
cat secdebdroneos-0.2.0-amd64.iso.part* > secdebdroneos-0.2.0-amd64.iso
sha256sum -c secdebdroneos-0.2.0-amd64.iso.sha256
```

## 💿 Come si prova

- **Chiavetta USB** (attenzione, cancella il disco indicato): `sudo dd if=secdebdroneos-0.2.0-amd64.iso of=/dev/sdX bs=4M status=progress oflag=sync`
- **VirtualBox o VMware Workstation**: 6 GB di RAM, firmware UEFI

La live entra da sola con l'utente `pilot`, senza password. L'avvio UEFI supporta Secure Boot; quello BIOS funziona con il menu standard.

## ⌨️ Comandi della distro

| Comando | Cosa fa |
|---|---|
| `sddo-check` | stato dell'ambiente: strumenti presenti, dispositivi collegati |
| `sddo-ssh-enable` | genera le chiavi host e avvia SSH, solo quando serve |
| `sddo-sitl-setup` | scarica PX4-Autopilot e avvia la simulazione SITL con jMAVSim |
| `sddo-sfondo` | riapplica lo sfondo del desktop |

## ⚖️ Uso responsabile

Gli strumenti di sicurezza inclusi vanno usati su sistemi propri o su sistemi per i quali si è ricevuta un'autorizzazione scritta.

## 💽 Installazione su disco

Dal desktop della live apri **Installa SecDebDroneOS**. Servono almeno **25 GB** di spazio su disco. Il sistema installato parte con XFCE.

## 🛠️ Build

```bash
./build.sh
```

Costruzione con `live-build` in container Docker. Vedi `config.env` per nome, versione e suite Debian.

## 📄 Licenza

GPL-3.0 — vedi [LICENSE](LICENSE).

---

Creata da **Fabio Carletti** aka *Ryuw*. *Read this page in [English](README.en.md).*
