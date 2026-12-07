---
author: Douglas DeMaio
date: 2026-12-07 10:00:00+01:00
layout: post
image: /wp-content/uploads/2026/12/xfce.png
license: CC-BY-SA-3.0
title: Hack Week Hacks the Week
categories:
- Announcements
- openSUSE
- Hack Week
tags:
- openSUSE
- SUSE
- Contribution
- Community
- Developers
- Project
- Login
- History
- Hack Week
- Hack Week 26
- Tumbleweed
- Leap
- MicroOS
- Aeon
- Agama
- Installer
- Testing
- Playwright
- AI
- Security
- Encryption
- TPM
- Btrfs
- eBPF
- Uyuni
- Xfce
- GNOME
- libadwaita
- Flathub
- Containers
- Virtualization
- QEMU
- Rust
- RISC-V
- Chromebook
- Gaming
- Retro
- Demoscene
- Robotics
- Museum
- Archive

---

Contributors spent last week hardening [openSUSE's](https://get.opensuse.org/) installers, polishing desktop flavors and getting new software and old games running on Tumbleweed and Leap.

[Hack Week 26](https://hackweek.opensuse.org/), which ran from Nov. 30 to Dec. 4 with the theme "Hack to the Future," provided a wave of productivity for people’s pet projects or through collectively turning ideas into action. The event centers on a week to work on projects of their choosing.

Projects are tracked publicly at [hackweek.opensuse.org](https://hackweek.opensuse.org/). Many of this year's landed directly in openSUSE, and others focused on getting the project in front of more developers.

Dan Čermák built a containerized booth demo. Visitors pick an openSUSE flavor on a touchscreen and get a live virtual machine on a large display.

Alberto Planas Dominguez built [subvol-digest](https://github.com/aplanas/subvol-digest), which seals a [MicroOS](https://microos.opensuse.org/) transaction with a single cryptographic hash covering a [Btrfs](https://btrfs.readthedocs.io/) snapshot's contents and metadata, including `/etc`. Modeled on [dm-verity](https://docs.kernel.org/admin-guide/device-mapper/verity.html), it uses an initrd and an [eBPF](https://ebpf.io/) module to enforce the hash, so tampering after a transaction closes can be detected.

Julio González Gil finished work begun last year to let [Uyuni](https://www.uyuni-project.org/), the upstream of [SUSE Multi-Linux Manager](https://www.suse.com/products/multi-linux-manager/), manage openSUSE [MicroOS](https://microos.opensuse.org/) clients. He submitted fixes for script-based registration along with documentation and test-environment support, and said he hopes the feature lands in the next Uyuni release. Matej Cepl, meanwhile, modernized [Moldavite](https://codefloe.com/mcepl/moldavite-branding), his MicroOS-based distribution, moving it from [Sway](https://swaywm.org/) to the [SomeWM](https://github.com/trip-zip/somewm) window manager.

Richard Brown is replacing the encryption setup in the installer for [Aeon](https://aeondesktop.org/), the immutable desktop. Aeon now relies mainly on TPM-based unlocking, which Brown said proved too unreliable for its laptop users over the past year. Brown said test builds should be ready soon and invited volunteers.

[Agama](https://agama-project.github.io/), the next-generation installer used by openSUSE, drew several projects. Ladislav Slezak published a read-only online demo so people can try Agama's interface in a browser without downloading an ISO. Ancor Gonzalez Sosa built two experimental text-based interfaces for it, a proof of concept with no immediate plans to ship.

Joaquin Rivera moved Agama's UI tests from [Puppeteer](https://pptr.dev/) to [Playwright](https://playwright.dev/), running against the same [Firefox](https://www.mozilla.org/firefox/) build the live ISO ships, which lays the groundwork for AI-assisted testing; this is where agents could use Playwright's accessibility snapshots to explore the installer, write new test scenarios, and possibly help to catch regressions. 

Josef Reidinger wrote [barelab](https://github.com/jreidinger/barelab), a [Rust](https://www.rust-lang.org/) terminal tool for managing local [QEMU](https://www.qemu.org/) virtual machines, to quickly test Agama with TPM2, Secure Boot, multipath storage and different disk sizes.

Maurizio Galli began a new theme for openSUSE [Xfce](https://www.xfce.org/) so GTK 2, GTK 3 and Xfce apps match the [GNOME](https://www.gnome.org/) apps built on [libadwaita](https://gnome.pages.gitlab.gnome.org/libadwaita/), which ignore traditional GTK themes. Galli said the mismatch leaves Xfce desktops looking split in two, especially as more libadwaita apps arrive from [Flathub](https://flathub.org/).

Eduardo Navarro packaged [GlitchTip](https://glitchtip.com/) 7.0.0, a self-hosted, [Sentry](https://sentry.io/)-compatible error tracker, for [Tumbleweed](https://get.opensuse.org/tumbleweed/). The packages work from his home project and are slated to move to a new devel project before submission to [Factory](https://en.opensuse.org/Portal:Factory). 

Elisei Roca built an openSUSE-based container image for the [OpenCloud](https://opencloud.eu/) file platform.

Ricardo Branco worked on [bugrep](https://github.com/ricardobranco777/bugme), a tool to search bug trackers across many distributions from one place.

Loic Devulder got [Tumbleweed](https://get.opensuse.org/tumbleweed/) running on a [Lenovo IdeaPad Slim 3 Chromebook](https://en.opensuse.org/HCL:Chromebooks). He also made progress on a Tumbleweed-based [Elemental3](https://github.com/rancher/elemental) image for [RISC-V](https://riscv.org/) and on [Leap 16](https://get.opensuse.org/leap/), [Slowroll](https://en.opensuse.org/Portal:Slowroll) and Tumbleweed support for the [Klipper](https://www.klipper3d.org/) 3D-printer firmware.

González Gil got the [Loki Software](https://www.lokigames.com/) port of [SimCity 3000](https://en.wikipedia.org/wiki/SimCity_3000) running again. On [Leap 16.1](https://get.opensuse.org/leap/16.1/) that meant enabling 32-bit emulation and submitting a fix to the [OSSP](https://github.com/libfuse/osspd) sound proxy package.

Andrea Manzini, meanwhile, put the openSUSE chameleon on a 1980s console. His "[Hack to the Future: Geeko McFly](https://ilmanzo.github.io/post/test-driven-nes-development-part-1/)" is a [Nintendo Entertainment System](https://en.wikipedia.org/wiki/Nintendo_Entertainment_System) game that can be played in a browser.

David Anes's ["A no-AI 4kb/8kb 3D + music + sync demoscene prod" project](https://hackweek.opensuse.org/26/projects/a-no-ai-4kb-slash-8kb-3d-plus-music-plus-sync-demoscene-prod) is working on a tiny executable that has to fit 3D graphics, music and synchronization into 4KB or 8KB, with an initial build target of 500 bytes and a final goal of 8KB; the stated goal, "No AI, pure coding, real engineering." 

Baldarn's robotics ambition is real. The SO-101 robot arm that learns a task from human demonstrations and then performs it, trained locally with [Hugging Face's LeRobot](https://huggingface.co/lerobot) and orchestrated by a private AI agent running entirely on open source software. 

One of the continuing Hack Week project's takes on a historical appeal; the ["Preserve SUSE's history"](https://hackweek.opensuse.org/26/projects/preserve-suses-history) is hard to beat. The project is archiving the old SUSE/SuSE/S.u.S.E boxed releases rescued from a dissolved warehouse, inventorying them and putting at least one copy of each into a virtual museum, with a physical copy of the archive now transferred to the [Museum for Industrial Culture](https://museums.nuernberg.de/museum-for-industrial-culture/), which will give the next generations a chance to see where one of the oldest Linux distributions began. I

Projects are tracked publicly at [hackweek.opensuse.org](https://hackweek.opensuse.org/).

Organizers are asking participants to post 30-second project videos for social media and to log their projects on the [Hack Week site](https://hackweek.opensuse.org/).

<meta name="keywords" content="openSUSE, Hack Week, Hack Week 26, Tumbleweed, Leap, MicroOS, Aeon, Agama, Installer, Testing, Playwright, AI, Security, Encryption, TPM, Btrfs, eBPF, Uyuni, Xfce, GNOME, libadwaita, Flathub, Containers, Virtualization, QEMU, Rust, RISC-V, Chromebook, Gaming, Retro, Demoscene, Robotics, Museum, Archive">
