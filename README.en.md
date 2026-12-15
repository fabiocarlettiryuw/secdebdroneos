# SecDebDroneOS

<p align="center">
  <img src="docs/banner.png" alt="SecDebDroneOS" width="100%">
</p>

*Leggi questa pagina in [italiano](README.md).*

A live GNU/Linux distribution based on **Debian 13 "trixie"**, created by Fabio Carletti aka Ryuw and built for working with drones and UAV systems: flight log analysis, SITL simulation, flight controller connectivity, networking and security tooling.

**Version:** 0.1.0 "Icarus" — `amd64` architecture

---

## Download

Ready-made images are on the [Releases](https://github.com/fabiocarlettiryuw/secdebdroneos/releases/latest) page. The ISO is larger than 2 GB, so it is split into parts: download every `part*` file along with the `.sha256`, then reassemble and verify:

    cat secdebdroneos-0.1.0-amd64.iso.part* > secdebdroneos-0.1.0-amd64.iso
    sha256sum -c secdebdroneos-0.1.0-amd64.iso.sha256

## What it is

A hybrid ISO image, bootable from USB or in a virtual machine, with an XFCE desktop and the Calamares graphical installer. It is meant to keep a ready-to-use environment on a USB stick, so you can work on a drone without installing anything.

It boots **live**, with the user `pilot` and no password, or it can be installed to disk.

## Why it exists

People who work with drones sit across two worlds that rarely talk to each other. On one side telemetry, flight logs and flight controller firmware. On the other networks, protocols and their security — and the drone market keeps growing, in Italy and abroad.

The two worlds overlap more than it seems. MAVLink was designed with neither authentication nor encryption. Radio links travel in the clear. Ground stations often run on machines shared with everything else, serial ports open to whoever walks by. In front of a log, a flight incident and a security incident look remarkably alike.

SecDebDroneOS puts the tools of both worlds on the same USB stick: read a PX4 `.ulg` file and, in the same environment, capture the traffic of the link that produced it. Without installing anything, without carrying your work laptop around, without leaving traces on the host machine.

## Who it is for

- People operating drones who want an environment ready to connect, diagnose and update in the field
- People analysing a flight after something went wrong, who need both the logs and the traffic
- People running courses, who need every laptop in the room to start from the exact same system
- People studying UAV protocol security, who prefer an ephemeral environment to a dirty machine

The network analysis tools included are to be used on your own systems, or on systems for which you hold written authorisation. The distribution does not change that principle: it takes it for granted.

## Features

- Debian 13, kernel and non-free firmware included
- Lightweight XFCE desktop, Italian language, `it` keyboard layout, `Europe/Rome` timezone
- UEFI boot with Secure Boot (signed shim) and legacy BIOS boot
- Calamares graphical installer
- udev rules for the most common flight controllers
- SSH installed but **disabled** at boot, with no pre-generated host keys

## What is inside

**Flight and telemetry**

| Tool | Use |
|---|---|
| MAVProxy, pymavlink | MAVLink console, telemetry scripting |
| pyulog | reading PX4 `.ulg` logs (`ulog_info`, `ulog2csv`, `ulog_params`) |
| QGroundControl | ground control station |
| dronecan | DroneCAN/UAVCAN bus |
| can-utils, i2c-tools | bus diagnostics |
| dfu-util, openocd, stlink-tools | microcontroller flashing |
| gpsbabel, gdal-bin | track conversion and geospatial data |

**Networking and security**

nmap, wireshark, rkhunter, openssh-server (disabled)

**System and productivity**

Full LibreOffice, VLC, Audacity, GParted, 7zip, cmatrix

**PX4 build environment**

cmake, ninja-build, the Python dependencies and a JRE, to build and run the SITL simulation.

## Commands specific to the distribution

| Command | What it does |
|---|---|
| `sddo-check` | environment status: tools present, devices connected |
| `sddo-ssh-enable` | generates host keys and starts SSH, only when needed |
| `sddo-sitl-setup` | downloads PX4-Autopilot and starts the SITL simulation with jMAVSim |
| `sddo-sfondo` | reapplies the desktop wallpaper |

The Python UAV tools live in a virtual environment under `/opt/uav-venv`, with the entry points already in `PATH`.

## Recognised devices

udev rules create stable names for flight controllers:

| Link | Hardware |
|---|---|
| `/dev/pixhawk` | Pixhawk and clones |
| `/dev/ardupilot` | ArduPilot boards |
| `/dev/cubepilot` | CubePilot |
| `/dev/sikradio` | SiK telemetry radios |

The `pilot` user is already in the `dialout` group, so serial ports are accessible without `sudo`. `brltty` is disabled on CH340 and CP210x adapters, which it would otherwise claim for itself.

## Requirements

**To run the live image:** 6 GB of RAM, booting from USB or in a VM. The SITL simulation needs at least 8 GB and a few cores.

**To build the image:** Debian with Docker, 25 GB of free space and a decent connection. The first build downloads roughly 2.5 GB of packages; later ones use the cache.

## How to build it

    git clone https://github.com/fabiocarlettiryuw/secdebdroneos.git
    cd secdebdroneos
    ./build.sh

The build runs inside a `debian:trixie` container with live-build, so the environment is always the same. It takes 20 to 50 minutes depending on the connection.

Other modes:

    ./build.sh --native   # without Docker, requires live-build on the host
    ./build.sh --clean    # removes artefacts while keeping the package cache

The result is `secdebdroneos-0.1.0-amd64.iso` in the project root.

`config.env` holds name, version, user and mirrors: edit that file rather than the individual hooks.

## How to try it

    # on a USB stick (WARNING: this erases the device you name)
    sudo dd if=secdebdroneos-0.1.0-amd64.iso of=/dev/sdX bs=4M status=progress oflag=sync

    # or in VirtualBox: 4 GB of RAM, EFI enabled, VBoxSVGA graphics controller

## Known issues

- PlotJuggler is not packaged in Debian 13: it has to be installed manually as an AppImage.
- FlightPlot is not fetched by the hooks, as the project no longer publishes a ready-made `.jar`.
- The Debian stable branch has no repository carrying some drone-oriented programs.
- The image exceeds 2 GB, so GitHub releases carry it split into parts.

To reassemble a split image:

    cat secdebdroneos-0.1.0-amd64.iso.part* > secdebdroneos-0.1.0-amd64.iso
    sha256sum -c secdebdroneos-0.1.0-amd64.iso.sha256

## Planned for 0.2.0

Debian Testing with more recent drivers, SDR and radio frequency tooling, a complete Plymouth theme, Calamares branding, a smaller image, PlotJuggler included, digest-pinned actions, and more cybersecurity and digital forensics tools.

## Licence

GPL-3.0. The Debian packages included keep their own licences.

---

Created by **Fabio Carletti** aka *Ryuw*.
