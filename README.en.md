<p align="center">
  <img src="docs/banner.png" alt="SecDebDroneOS" width="100%">
</p>

# SecDebDroneOS

> A **Debian live** distribution built around **information security**, with a specific focus on the world of **drones and UAVs**.

*Leggi questa pagina in [italiano](README.md).*

## 🎯 Vision

SecDebDroneOS set out to be a **reference point** for people working on security in the UAV world. Drones keep gaining ground — logistics, monitoring, industrial inspection, agriculture, defence — yet **there is still no organic collection of tools** meant to analyse, test and secure their ecosystem. This distribution brings together, in a single live environment ready to use, the security, digital forensics, software-defined radio (SDR) and UAV control tools that would otherwise have to be hunted down, installed and configured one by one.

## 🆕 What's new in 0.2.0 "Daedalus"

Release 0.2.0 is built on **Debian testing** (0.1.0 was on Debian stable), to assess adopting it in future releases and to ship more recent tooling. It adds a substantial arsenal for digital forensics, data recovery and hardening.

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

### 🧰 Utilities and desktop
- **gimp**, **chromium**, **filezilla**, **mplayer**, **unrar-free**, **xarchiver**, **python3**

### ⏳ Coming
- **radare2** (reverse engineering): currently not installable on Debian testing because of a dependency transition. It is included on a *best-effort* basis and will return automatically as soon as testing restores it.

### 🎨 Experience
- New **Circuit** wallpaper (a quadcopter on a printed circuit board)
- New boot splash with the distribution name and the year **2027**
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

## 🛠️ Build

```bash
./build.sh
```

Built with `live-build` inside a Docker container. See `config.env` for name, version and Debian suite.

## 📄 Licence

GPL-3.0 — see [LICENSE](LICENSE).

---

Created by **Fabio Carletti** aka *Ryuw*.
