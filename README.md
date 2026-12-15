<p align="center">
  <img src="docs/banner.png" alt="SecDebDroneOS" width="100%">
</p>

# SecDebDroneOS

> Distribuzione **Debian live** orientata alla **sicurezza informatica**, con un focus specifico sul mondo dei **droni / UAV**.

*Read this page in [English](README.en.md).*

## 🎯 Visione

SecDebDroneOS nasce per essere un **punto di riferimento** per chi lavora sulla sicurezza nel mondo UAV. I droni stanno prendendo sempre più piede — logistica, monitoraggio, ispezione industriale, agricoltura, difesa — ma **oggi non esiste una raccolta organica di strumenti** pensata per analizzarne, testarne e metterne in sicurezza l'ecosistema. Questa distribuzione riunisce, in un unico ambiente live pronto all'uso, gli strumenti di sicurezza, analisi forense, radio software-defined (SDR) e controllo UAV che normalmente andrebbero cercati, installati e configurati uno a uno.

## 🆕 Novità della 0.2.0 "Daedalus"

La 0.2.0 è costruita su **Debian testing** (la 0.1.0 era su Debian stable), per valutarne l'adozione nelle prossime release e includere strumenti più aggiornati. Aggiunge un corposo arsenale di analisi forense, recupero dati e hardening.

### 🔬 Analisi forense e recupero dati
- **forensics-all** — metapacchetto con la suite forense ufficiale di Debian
- **sleuthkit** — analisi di file system e immagini disco (CLI)
- **autopsy** — interfaccia grafica forense su The Sleuth Kit
- **guymager** — acquisizione forense di immagini disco (dd / EWF)
- **foremost**, **scalpel** — file carving per il recupero di file da immagini
- **testdisk** — recupero di partizioni e file cancellati (include PhotoRec)
- **ext3grep** — recupero file da file system ext3
- **ddrescueview**, **ddrutility** — supporto e visualizzazione per il recupero di dischi danneggiati
- **safecopy** — copia di dati da supporti difettosi
- **fatcat** — analisi a basso livello di file system FAT
- **time-decode** — decodifica di timestamp in formati diversi
- **hexcompare** — confronto esadecimale di file

### 🛡️ Anti-malware e hardening
- **clamav** — antivirus open source
- **chkrootkit** — rilevamento rootkit
- **unhide** — individuazione di processi e porte nascosti
- **apparmor** — Mandatory Access Control per confinare i processi
- **ufw** — firewall semplificato
- **secure-delete** — cancellazione sicura di file e spazio libero
- **bleachbit** — pulizia del sistema e rimozione tracce

### 🌐 Web e pentest
- **ffuf** — fuzzing web veloce (directory, parametri, vhost)
- **gobuster** — brute force di directory, DNS e vhost
- **fcrackzip** — crack di archivi ZIP protetti
- **sslsplit** — intercettazione e analisi di connessioni SSL/TLS

### 🧰 Utility e desktop
- **gimp**, **chromium**, **filezilla**, **mplayer**, **unrar-free**, **xarchiver**, **python3**

### ⏳ In arrivo
- **radare2** (reverse engineering): al momento non installabile su Debian testing per una transizione di dipendenze. È incluso in modalità *best-effort* e rientrerà automaticamente appena testing lo ripristina.

### 🎨 Esperienza
- Nuovo sfondo **Circuit** (quadricottero su circuito stampato)
- Nuova schermata di avvio con nome distro e anno **2027**
- All'apertura del terminale: output di `uname -a` seguito dal saluto *"Padrone, sono al tuo servizio."* e dal logo ASCII del drone

## 🧩 Già presenti dalla 0.1.0 "Icarus"
- **wireshark** — analisi del traffico di rete
- **gnuradio** + **hackrf** — SDR per l'analisi dei segnali radio
- **sqlmap** — test di SQL injection
- **hydra** — brute force di credenziali
- **tcpdump** — cattura pacchetti
- **lynis** — audit di sicurezza del sistema
- **QGroundControl** e strumenti **MAVLink** — controllo e analisi di droni/UAV
- Lingua, fuso orario (Europe/Rome) e tastiera italiani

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

---

Ideato e realizzato da **Fabio Carletti** aka *Ryuw*.
