<p align="center">
  <img src="docs/banner.png" alt="SecDebDroneOS" width="100%">
</p>

# SecDebDroneOS

> Distribuzione **Debian live** orientata alla **sicurezza informatica**, con un focus specifico sul mondo dei **droni / UAV**.

## 🎯 Visione

SecDebDroneOS nasce per essere un **punto di riferimento** per chi lavora sulla sicurezza nel mondo UAV. I droni stanno prendendo sempre più piede — logistica, monitoraggio, ispezione industriale, agricoltura, difesa — ma **oggi non esiste una raccolta organica di strumenti** pensata per analizzarne, testarne e metterne in sicurezza l'ecosistema. Questa distribuzione riunisce, in un unico ambiente live pronto all'uso, gli strumenti di sicurezza, analisi forense, radio (SDR) e controllo UAV che normalmente andrebbero cercati, installati e configurati uno a uno.

## 🆕 Novità della 0.2.0 "Daedalus"

Costruita su **Debian testing** (la 0.1.0 era su Debian stable). Rispetto alla prima versione aggiunge un arsenale forense e di recupero dati, strumenti Wi-Fi, e — come eccezioni mirate — **Metasploit** (repo ufficiale Rapid7), **dronesploit** (PyPI) e **Tailscale** (repo ufficiale del progetto). Nuovo sfondo *Circuit*, splash di avvio con anno **2027**, e `uname -a` prima del saluto in terminale. Menu di avvio UEFI in italiano e installatore con grafica propria. Kernel **PREEMPT_RT** (realtime) per audio e SDR a bassa latenza. Amplia inoltre la parte offensiva e di analisi con strumenti di **web recon e OSINT**, **Windows / Active Directory / RDP**, **stress test / DoS**, **audit crittografico e SBOM** e **Bluetooth**.

## 🧰 Programmi inclusi

> Selezione dei principali strumenti. La lista completa dei pacchetti apt è in [`docs/pacchetti-0.2.0.txt`](docs/pacchetti-0.2.0.txt). Il metapacchetto `forensics-all` porta con sé l'intera suite forense ufficiale Debian, qui solo in parte elencata.

### 🚁 Droni / UAV
QGroundControl · MAVProxy · pymavlink · **dronesploit** · dronecan · pyulog (log PX4/ULog) · gpredict · stlink-tools · openocd · dfu-util · gpsd · gpsbabel · gpscorrelate · viking

### 🛰️ SDR / radio
GNU Radio (+ Companion) · SDR++ · SDRangel · HackRF · rtl-sdr · rtl-433 · bladeRF · SoapySDR · inspectrum · multimon-ng · readsb (ADS-B)

### 📻 Radioamatore
fldigi · FreeDV · JS8Call · Dire Wolf · Pat (Winlink) · QLog · CQRLOG · Hamlib (rigctl) · Xastir (APRS) · CHIRP (programmazione ricetrasmettitori)

### 🔬 Analisi forense e recupero dati
The Sleuth Kit · Autopsy · Guymager · ewf-tools · afflib-tools · dc3dd · foremost · scalpel · magicrescue · recoverjpeg · TestDisk · PhotoRec · extundelete · ext4magic · ext3grep · ddrescueview · ddrutility · safecopy · myrescue · RegRipper · reglookup · pff-tools · pasco · vinetto · rifiuti2 · aeskeyfind · aesfix · memdump · hashdeep · ssdeep · time-decode · hexcompare · dislocker (volumi BitLocker)

### 🛡️ Anti-malware e hardening
ClamAV · chkrootkit · rkhunter · unhide · YARA · AppArmor · ufw · secure-delete · BleachBit

### 🌐 Rete, web e pentest
**Metasploit Framework** · Nmap (+ ncat) · masscan · Wireshark / tshark · tcpdump · ngrep · dsniff · sqlmap · ffuf · gobuster · dirb · wfuzz · Hydra · Medusa · Ncrack · brutespray · John the Ripper · hashcat · fcrackzip · sslsplit · ssldump · testssl.sh · smbmap · impacket · polenum · ldapdomaindump · sherlock · exiftool · binwalk · crunch · paramspider · waymore · zmap · bettercap · pocsuite3

### 🔎 Web recon e OSINT
dirsearch · arjun · whatweb · parsero · assetfinder · recon-ng · sublist3r

### 💥 Stress test / DoS
siege · slowhttptest · dhcpig · goldeneye

### 🪟 Windows / Active Directory / RDP
impacket · rdesktop · xfreerdp3 (FreeRDP 3)

### 🔐 Audit crittografico e SBOM
CryptoLyzer (TLS/SSH/DNSSEC/IKE) · Syft (SBOM) · Scapy (manipolazione pacchetti)

### 🔒 Accesso remoto e VPN
OpenSSH con scambio di chiavi post-quantistico (ML-KEM) · **Tailscale** — installati ma **spenti**: SSH si attiva con `sddo-ssh-enable`, Tailscale con `sudo systemctl enable --now tailscaled` e poi `sudo tailscale up`.

### 📶 Wi-Fi
wifite · aircrack-ng · reaver · bully · hcxtools · hcxdumptool · cowpatty · pixiewps · mdk4

### 📡 Bluetooth
btscanner · ubertooth (Ubertooth One)

### 🧩 Steganografia e crack archivi
steghide · stegseek · stegcracker · fcrackzip

### 🖥️ Utility e desktop
apt-fast · geany · mousepad · vim · GIMP · Chromium · Firefox ESR · FileZilla · VLC · mpv · LibreOffice · cryptsetup · GParted · xarchiver · unrar-free

## 🎮 Fun

Un po' di svago da terminale (ASCII / ncurses), per staccare tra un log e l'altro: **pacman4console** (Pac-Man), **ninvaders** (Space Invaders), **vitetris** (Tetris) e **cmatrix** (effetto "pioggia" di Matrix).

## ⏳ Note su Debian testing
`radare2` ed `ettercap` sono rimasti **fuori** da questa release: durante il build non erano installabili da testing (transizione di dipendenze per radare2, rimozione da testing per ettercap). Verranno rivalutati per le release future.

## ⬇️ Download e ricostruzione dell'ISO

L'immagine è pubblicata nella sezione **Releases**, suddivisa in più file da 400 MB. Per ricomporla:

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
