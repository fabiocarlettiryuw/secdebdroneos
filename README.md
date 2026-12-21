<p align="center">
  <img src="docs/banner.png" alt="SecDebDroneOS" width="100%">
</p>

# SecDebDroneOS

> Distribuzione **Debian live** orientata alla **sicurezza informatica**, con un focus specifico sul mondo dei **droni / UAV**.

## 🎯 Visione

SecDebDroneOS nasce per essere un **punto di riferimento** per chi lavora sulla sicurezza nel mondo UAV. I droni stanno prendendo sempre più piede — logistica, monitoraggio, ispezione industriale, agricoltura, difesa — ma **oggi non esiste una raccolta organica di strumenti** pensata per analizzarne, testarne e metterne in sicurezza l'ecosistema. Questa distribuzione riunisce, in un unico ambiente live pronto all'uso, gli strumenti di sicurezza, analisi forense, radio (SDR) e controllo UAV che normalmente andrebbero cercati, installati e configurati uno a uno.

## 🆕 Novità della 0.2.0 "Daedalus"

Costruita su **Debian testing** (la 0.1.0 era su Debian stable). Rispetto alla prima versione aggiunge un arsenale forense e di recupero dati, strumenti Wi-Fi, e — come eccezioni mirate — **Metasploit** (repo ufficiale Rapid7) e **dronesploit** (PyPI). Nuovo sfondo *Circuit*, splash di avvio con anno **2027**, e `uname -a` prima del saluto in terminale. Kernel **PREEMPT_RT** (realtime) per audio e SDR a bassa latenza.

## 🧰 Programmi inclusi

> Selezione dei principali strumenti. La lista completa dei pacchetti apt è in [`docs/pacchetti-0.2.0.txt`](docs/pacchetti-0.2.0.txt). Il metapacchetto `forensics-all` porta con sé l'intera suite forense ufficiale Debian, qui solo in parte elencata.

### 🚁 Droni / UAV
QGroundControl · MAVProxy · pymavlink · **dronesploit** · dronecan · pyulog (log PX4/ULog) · gpredict · stlink-tools · openocd · dfu-util · gpsd · gpsbabel · gpscorrelate · viking

### 🛰️ SDR / radio
GNU Radio (+ Companion) · SDR++ · SDRangel · HackRF · rtl-sdr · rtl-433 · bladeRF · SoapySDR · inspectrum · multimon-ng · readsb (ADS-B)

### 📻 Radioamatore
fldigi · FreeDV · JS8Call · Dire Wolf · Pat (Winlink) · QLog · CQRLOG · Hamlib (rigctl) · Xastir (APRS)

### 🔬 Analisi forense e recupero dati
The Sleuth Kit · Autopsy · Guymager · ewf-tools · afflib-tools · dc3dd · foremost · scalpel · magicrescue · recoverjpeg · TestDisk · PhotoRec · extundelete · ext4magic · ext3grep · ddrescueview · ddrutility · safecopy · myrescue · RegRipper · reglookup · pff-tools · pasco · vinetto · rifiuti2 · aeskeyfind · aesfix · memdump · hashdeep · ssdeep · time-decode · hexcompare · dislocker (volumi BitLocker)

### 🛡️ Anti-malware e hardening
ClamAV · chkrootkit · rkhunter · unhide · YARA · AppArmor · ufw · secure-delete · BleachBit

### 🌐 Rete, web e pentest
**Metasploit Framework** · Nmap (+ ncat) · masscan · Wireshark / tshark · tcpdump · ngrep · dsniff · sqlmap · ffuf · gobuster · dirb · wfuzz · Hydra · Medusa · Ncrack · brutespray · John the Ripper · hashcat · fcrackzip · sslsplit · ssldump · testssl.sh · smbmap · impacket · polenum · ldapdomaindump · sherlock · exiftool · paramspider · waymore · zmap · bettercap · pocsuite3

### 📶 Wi-Fi
wifite · aircrack-ng · reaver · bully · hcxtools · hcxdumptool · cowpatty · pixiewps · mdk4

### 🧩 Steganografia e crack archivi
steghide · stegseek · stegcracker · fcrackzip

### 🖥️ Utility e desktop
geany · mousepad · vim · GIMP · Chromium · Firefox ESR · FileZilla · VLC · mpv · LibreOffice · cryptsetup · GParted · xarchiver · unrar-free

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

## 🛠️ Build

```bash
./build.sh
```

Costruzione con `live-build` in container Docker. Vedi `config.env` per nome, versione e suite Debian.

## 📄 Licenza

GPL-3.0 — vedi [LICENSE](LICENSE).
