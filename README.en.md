<p align="center">
  <img src="docs/banner-en.png" alt="SecDebDroneOS" width="100%">
</p>

# SecDebDroneOS

> A **Debian live** distribution built around **information security**, with a specific focus on the world of **drones and UAVs**.

*Leggi questa pagina in [italiano](README.md).*

## 🎯 Vision

SecDebDroneOS set out to be a **reference point** for people working on security in the UAV world. Drones keep gaining ground — logistics, monitoring, industrial inspection, agriculture, defence — yet **there is still no organic collection of tools** meant to analyse, test and secure their ecosystem. This distribution brings together, in a single live environment ready to use, the security, digital forensics, software-defined radio (SDR) and UAV control tools that would otherwise have to be hunted down, installed and configured one by one.

## 🖼️ Screenshots

<p align="center">
  <a href="docs/schermata-menu.png"><img src="docs/schermata-menu.png" alt="XFCE desktop with the ham radio menu open" width="49%"></a>
  <a href="docs/schermata-sddo-check.png"><img src="docs/schermata-sddo-check.png" alt="Terminal showing the sddo-check output" width="49%"></a>
</p>

## 🆕 What's new in 0.2.0 "Daedalus"

Built on **Debian testing** (0.1.0 was on Debian stable).

- **Digital forensics and data recovery:** the whole `forensics-all` suite, with Autopsy, Plaso, Guymager and TestDisk
- **Pentest:** **Metasploit** (official Rapid7 repository), **dronesploit** (PyPI), bettercap, zmap, pocsuite3
- **Web recon and OSINT, Windows / Active Directory, stress testing, crypto audit and SBOM**
- **Radio:** SDR++, SDRangel and a ham radio collection, from fldigi to CHIRP
- **Wi-Fi, Bluetooth, RFID**, plus password and hash tools
- **Remote access:** SSH with post-quantum key exchange and **Tailscale** (official repository), both switched off until you enable them
- **PREEMPT_RT kernel** (realtime) for low-latency audio and SDR
- **Look and feel:** *Circuit* wallpaper, 2027 splash, UEFI boot menu (in Italian) and a branded installer

The full list of changes is in the [CHANGELOG](CHANGELOG.md) (in Italian).

## 🧰 Included software

> A selection of the main tools, checked against the published ISO. The full list of 3,034 apt packages is in [`docs/pacchetti-0.2.0.txt`](docs/pacchetti-0.2.0.txt). The `forensics-all` metapackage brings in Debian's entire official forensics suite, only partly listed here.

### 🚁 Drones / UAV
QGroundControl · MAVProxy · pymavlink · **dronesploit** · dronecan · pyulog (PX4/ULog logs) · stlink-tools · OpenOCD · dfu-util · can-utils · i2c-tools · minicom · picocom · gpsd · gpsbabel · gpscorrelate · GDAL · Viking

### 🛰️ SDR / radio
GNU Radio (+ Companion) · SDR++ · SDRangel · HackRF · rtl-sdr · rtl-433 · bladeRF · SoapySDR · inspectrum · multimon-ng · readsb (ADS-B)

### 📻 Ham radio
fldigi · FreeDV · JS8Call · Dire Wolf · Pat (Winlink) · QLog · CQRLOG · Hamlib (rigctl) · Xastir (APRS) · CHIRP (transceiver programming) · gpredict (satellites) · VOACAP (HF propagation)

### 🔬 Digital forensics and data recovery
The Sleuth Kit · Autopsy · **Plaso** (timeline) · Guymager · xmount · ewf-tools · afflib-tools · dc3dd · foremost · scalpel · magicrescue · recoverjpeg · TestDisk · PhotoRec · extundelete · ext4magic · ext3grep · fatcat · scrounge-ntfs · ddrescueview · ddrutility · safecopy · recoverdm · myrescue · RegRipper · reglookup · winregfs · creddump7 · GrokEVT · usbrip (USB history) · pff-tools · undbx · pasco · galleta · vinetto · rifiuti2 · readpe · missidentify · aeskeyfind · rsakeyfind · aesfix · memdump · mac-robber · chaosreader · hashdeep · hashrat · ssdeep · ExifTool · exifprobe · time-decode · hexcompare · dislocker (BitLocker volumes)

### 🛡️ Anti-malware and hardening
ClamAV · YARA · chkrootkit · rkhunter · unhide · **Lynis** · AppArmor · ufw · secure-delete · wipe · BleachBit

### 🌐 Network, web and pentest
**Metasploit Framework** · Nmap (+ ncat) · masscan · zmap · pnscan · nbtscan · ike-scan (IPsec VPNs) · braa (SNMP) · Wireshark / tshark · tcpdump · tcpick · ngrep · dsniff · bettercap · sslsplit · ssldump · testssl.sh · sqlmap · ffuf · gobuster · dirb · wfuzz · doona · pocsuite3 · SploitScan (CVE) · Pompem · graudit (code auditing) · binwalk

### 🔑 Passwords and hashes
John the Ripper · hashcat · Hydra · Medusa · Ncrack · brutespray · hashID · ophcrack · samdump2 · CeWL · crunch · maskprocessor · statsprocessor · bruteforce-luks · bruteforce-wallet · bruteforce-salted-openssl · sucrack · cisco7crack · rephrase

### 🔎 Web recon and OSINT
recon-ng · dirsearch · arjun · whatweb · parsero · assetfinder · sublist3r · dnsrecon · altdns · paramspider · waymore · sherlock · exiflooter

### 💥 Stress testing / DoS
siege · slowhttptest · dhcpig · goldeneye

### 🪟 Windows / Active Directory / RDP
impacket · ldapdomaindump · polenum · smbmap · rdesktop · xfreerdp3 (FreeRDP 3)

### 🔐 Crypto audit and SBOM
CryptoLyzer (TLS/SSH/DNSSEC/IKE) · Syft (SBOM) · Scapy (packet crafting)

### 🔒 Remote access and VPN
OpenSSH with post-quantum key exchange (ML-KEM) · **Tailscale** — installed but **switched off**: enable SSH with `sddo-ssh-enable`, Tailscale with `sudo systemctl enable --now tailscaled`, then `sudo tailscale up`.

### 📶 Wi-Fi
wifite · aircrack-ng · reaver · bully · hcxtools · hcxdumptool · hcxkeys · cowpatty · pixiewps · mdk3 · mdk4

### 📡 Bluetooth, RFID and smart cards
btscanner · ubertooth (Ubertooth One) · mfoc (MIFARE Classic) · mfcuk (MIFARE Classic) · GPShell

### 🧩 Steganography and encrypted archives
steghide · stegseek · stegcracker · stegsnow · snowdrop · fcrackzip · ccrypt

### 📊 System monitoring
btop · htop · atop · nmon · glances · s-tui · iftop · iotop · ncdu · smartmontools · inxi

### 🖥️ Utilities and desktop
apt-fast · geany · mousepad · vim · GIMP · Audacity · VLC · mpv · MPlayer · FFmpeg · LibreOffice · Firefox ESR · Chromium · FileZilla · Transmission · uGet · aria2 · GParted · Mintstick (USB stick writer) · cryptsetup · stunnel · memtest86+ · xarchiver · unrar-free

## 🎮 Fun

A little terminal entertainment (ASCII / ncurses) between one log and the next: **pacman4console** (Pac-Man), **ninvaders** (Space Invaders), **vitetris** (Tetris) and **cmatrix** (the Matrix "rain" effect).

## ⬇️ Downloading and reassembling the ISO

- **Whole ISO, ready to use:** download it from [SourceForge](https://sourceforge.net/projects/secdebdroneos/files/iso-0.2.0/)
- **Split into 400 MB files:** under [Releases](https://github.com/fabiocarlettiryuw/secdebdroneos/releases/latest) on GitHub

It is the same image. If you download the files from GitHub, put them back together with the first line; the second one verifies the ISO in both cases:

```bash
cat secdebdroneos-0.2.0-amd64.iso.part* > secdebdroneos-0.2.0-amd64.iso
sha256sum -c secdebdroneos-0.2.0-amd64.iso.sha256
```

## 💿 Trying it out

- **USB stick** (warning, this erases the disk you name): `sudo dd if=secdebdroneos-0.2.0-amd64.iso of=/dev/sdX bs=4M status=progress oflag=sync`
- **VirtualBox or VMware Workstation**: 6 GB of RAM, UEFI firmware

The live system logs in by itself as `pilot`, with no password. UEFI boot supports Secure Boot; BIOS boot works with the standard menu.

## ⌨️ Distribution commands

| Command | What it does |
|---|---|
| `sddo-check` | environment status: tools present, devices connected |
| `sddo-ssh-enable` | generates the host keys and starts SSH, only when you need it |
| `sddo-sitl-setup` | downloads PX4-Autopilot and starts the SITL simulation with jMAVSim |
| `sddo-sfondo` | reapplies the desktop wallpaper |

## ⚖️ Responsible use

Use the included security tools only on your own systems, or on systems you have written authorisation to test.

## 💽 Installing to disk

On the live desktop, open **Installa SecDebDroneOS**. You need at least **25 GB** of disk space. The installed system starts with XFCE.

## 🛠️ Build

```bash
./build.sh
```

Built with `live-build` inside a Docker container. See `config.env` for name, version and Debian suite.

## 📄 Licence

GPL-3.0 — see [LICENSE](LICENSE).

---

Created by **Fabio Carletti** aka *Ryuw*.
