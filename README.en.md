<p align="center">
  <img src="docs/banner.png" alt="SecDebDroneOS" width="100%">
</p>

# SecDebDroneOS

> A **Debian live** distribution built around **information security**, with a specific focus on the world of **drones and UAVs**.

*Leggi questa pagina in [italiano](README.md).*

## 🎯 Vision

SecDebDroneOS set out to be a **reference point** for people working on security in the UAV world. Drones keep gaining ground — logistics, monitoring, industrial inspection, agriculture, defence — yet **there is still no organic collection of tools** meant to analyse, test and secure their ecosystem. This distribution brings together, in a single live environment ready to use, the security, digital forensics, software-defined radio (SDR) and UAV control tools that would otherwise have to be hunted down, installed and configured one by one.

## 🆕 What's new in 0.2.0 "Daedalus"

Release 0.2.0 is built on **Debian testing** (0.1.0 was on Debian stable), to assess adopting it in future releases and to ship more recent tooling. It adds a substantial arsenal for digital forensics, data recovery and hardening, plus web recon and OSINT, Windows / Active Directory, stress testing, crypto auditing and Bluetooth.

### 🔬 Digital forensics and data recovery
- **forensics-all** — metapackage with Debian's official forensics suite
- **sleuthkit** — file system and disk image analysis (CLI)
- **autopsy** — graphical forensics interface on top of The Sleuth Kit
- **guymager** — forensic acquisition of disk images (dd / EWF)
- **foremost**, **scalpel** — file carving to recover files from images
- **testdisk** — partition and deleted file recovery (includes PhotoRec)
- **ext3grep** — file recovery from ext3 file systems
- **ddrescueview**, **ddrutility** — support and visualisation for damaged disk recovery
- **safecopy** — copying data from faulty media
- **fatcat** — low-level analysis of FAT file systems
- **time-decode** — decoding timestamps across different formats
- **hexcompare** — hexadecimal file comparison

### 🛡️ Anti-malware and hardening
- **clamav** — open source antivirus
- **chkrootkit** — rootkit detection
- **unhide** — finding hidden processes and ports
- **apparmor** — Mandatory Access Control to confine processes
- **ufw** — simplified firewall
- **secure-delete** — secure wiping of files and free space
- **bleachbit** — system cleaning and trace removal

### 🌐 Web and pentesting
- **ffuf** — fast web fuzzing (directories, parameters, vhosts)
- **gobuster** — brute forcing of directories, DNS and vhosts
- **fcrackzip** — cracking password-protected ZIP archives
- **sslsplit** — interception and analysis of SSL/TLS connections

### 🔎 Web recon and OSINT
- **dirsearch**, **arjun** — directory and parameter discovery
- **whatweb** — web technology fingerprinting
- **assetfinder**, **sublist3r** — subdomain enumeration
- **recon-ng** — OSINT reconnaissance framework
- **parsero** — robots.txt auditing

### 💥 Stress testing / DoS
- **siege**, **slowhttptest**, **goldeneye** — HTTP load and DoS testing
- **dhcpig** — DHCP exhaustion testing

### 🪟 Windows / Active Directory / RDP
- **impacket** — toolkit for Windows / AD network protocols
- **rdesktop**, **xfreerdp3** — RDP clients

### 🔐 Crypto audit and SBOM
- **cryptolyzer** — analyser for TLS, SSH, DNSSEC and IKE settings
- **syft** — software bill of materials (SBOM) generator
- **scapy** — packet crafting and manipulation

### 🔒 Remote access and VPN
- **openssh-server** — with post-quantum key exchange (ML-KEM), installed but switched off, enable it with `sddo-ssh-enable`
- **tailscale** — from the project's official repository, installed but switched off, enable it with `sudo systemctl enable --now tailscaled`, then `sudo tailscale up`

### 📡 Bluetooth
- **btscanner** — Bluetooth device discovery
- **ubertooth** — tools for the Ubertooth One BLE sniffer

### 🧰 Utilities and desktop
- **binwalk** — firmware analysis, **crunch** — wordlist generator
- **apt-fast**, **gimp**, **chromium**, **filezilla**, **mplayer**, **unrar-free**, **xarchiver**, **python3**

### ⏳ Coming
- **radare2** (reverse engineering): currently not installable on Debian testing because of a dependency transition. It is included on a *best-effort* basis and will return automatically as soon as testing restores it.

### 🎨 Experience
- New **Circuit** wallpaper (a quadcopter on a printed circuit board)
- New boot splash with the distribution name and the year **2027**
- Redesigned UEFI boot menu (in Italian), also on the installed system, and a branded graphical installer
- On opening a terminal: the output of `uname -a`, followed by the greeting *"Padrone, sono al tuo servizio."* and the drone ASCII logo

## 🧩 Already there since 0.1.0 "Icarus"
- **wireshark** — network traffic analysis
- **gnuradio** + **hackrf** — SDR for radio signal analysis
- **sqlmap** — SQL injection testing
- **hydra** — credential brute forcing
- **tcpdump** — packet capture
- **lynis** — system security auditing
- **QGroundControl** and **MAVLink** tools — drone and UAV control and analysis
- Italian language, timezone (Europe/Rome) and keyboard layout

## ⬇️ Downloading and reassembling the ISO

The image is published under **Releases**, split into several 400 MB files. To put it back together:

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

On the live desktop, open **Installa SecDebDroneOS**. You need at least **25 GB** of disk space and 2 GB of RAM. The installed system starts with XFCE.

## 🛠️ Build

```bash
./build.sh
```

Built with `live-build` inside a Docker container. See `config.env` for name, version and Debian suite.

## 📄 Licence

GPL-3.0 — see [LICENSE](LICENSE).

---

Created by **Fabio Carletti** aka *Ryuw*.
