---
author: Douglas DeMaio 
date: 2026-12-04 09:00:00+02:00
layout: post
image: /wp-content/uploads/2025/07/planet.png
license: CC-BY-SA-3.0
title: Planet News Roundup
categories:
- Announcements
- openSUSE
- Planet
tags:
- openSUSE
- Contribution
- Community
- Developers
- Project
- Linux
- KDE
- Security
- Blogs



---

This is a roundup of articles from the openSUSE community listed on [planet.opensuse.org](https://planet.opensuse.org). This community blog feed aggregator lists the featured highlights below from Nov. 27 - Dec. 3. 

This week highlights openSUSE's move to SUSEID single sign-on, the 2026 openSUSE Board election results, and a Hack Week project that boots a QNAP TS-233 with a custom u-boot and Linux. It also covers OpenVINO 2026.5 with GGUF, NPU and 3-bit advances, WXConsoleSpawner for launching console apps from the desktop, and keyboard shortcut customization in Firefox 161. Rounding out the week are posts on Xterm and web-safe color palettes, an emacs lexical-binding warning on Tumbleweed, the FSF's December 2026 newsletter, and a reflection on why to keep writing.

**Here is a summary and links for each post:**

## [Introducing the openSUSE Advent Calendar](https://blog.geeko.jp/ftake/3670)
The [openSUSE Japanese user group](https://blog.geeko.jp/) introduces the openSUSE Advent Calendar 2026, where community members take turns publishing openSUSE posts from Dec. 1 to 25. The post explains how the Advent calendar tradition in Japan's tech communities works and notes that the Japanese openSUSE community has run its calendar since 2018. It also shares how writing a post became a first step toward volunteering at local events and the openSUSE.Asia Summit, and invites readers to pick an open date on [this year's calendar](https://adventar.org/calendars/13272).

## [Release is coming: syslog-ng 4.13.1](https://peter.czanik.hu/other/syslog-ng-release-is-coming-4131/)
[Peter Czanik](https://peter.czanik.hu/tags/planets/) announces that syslog-ng 4.13.1 is expected next week to fix two user-reported bugs that slipped into the 4.13.0 release. One issue affects JSON formatting and the other affects disk-based buffering, so users of either feature are advised to wait for the update. The post also links to the 4.13.0 release notes and lists ways to contact the syslog-ng community.

## [Tumbleweed Monthly Update - November 2026](https://news.opensuse.org/2026/12/03/tw-monthly-update-november/)
[openSUSE News](https://news.opensuse.org/) recaps a busy November for [openSUSE Tumbleweed](https://get.opensuse.org/tumbleweed/) with 23 snapshots, including KDE Gear 26.08.3, KDE Plasma 6.8.3 with KDE Frameworks 6.32.0, and systemd moving to the 262 series. The update covers PostgreSQL 19.0, LibreOffice 26.8.3.1, GIMP 3.2.8, Qt 6.12.1, Linux kernel 7.3.1 through 7.3.6, Mesa 26.2.8 and a GNOME 51.2 refresh. It also highlights storage updates such as xfsprogs 7.3.0, libblockdev 3.6.0, lvm2 2.03.44 and cryptsetup CNSA compliance changes, along with CVE fixes in PostgreSQL, LibreOffice, sssd, rpm and others.

## [FSF Free Software Supporter Roundup – December 2026](https://victorhckinthefreeworld.com/2026/12/02/recopilacion-del-boletin-de-noticias-de-la-free-software-foundation-diciembre-de-2026/)
[Victorhck's blog](https://victorhckinthefreeworld.com/) translates and summarizes the Free Software Foundation's December 2026 newsletter, linking to the English original and the Spanish edition. The roundup highlights articles on why software freedom matters in everyday devices, the risks of schools relying on proprietary software and Google's pressure around AI, and Aaron Swartz's lasting legacy. It also points readers to the full supporter issue and ways to help with FSF translation work.

## [Own u-boot on QNAP TS-233 NAS, vendor OS never booted](https://timojyrinki.gitlab.io/hugo/post/2026-12-02-qnap-ts233-uboot/)
[Timo's openSUSE Posts](https://timojyrinki.gitlab.io/hugo/) describes a Hack Week project to install a custom SPL loader and u-boot on a QNAP TS-233 without ever booting the vendor OS. The post explains entering MaskROM mode, flashing the bootloader over USB, wiring a serial console, and installing a standard aarch64 Linux system. It also notes that the mainline kernel recognizes the RK3568 hardware, including the Mali-G52 GPU, Rockchip RGA and Hantro VPU.

## [Modify Keyboard Shortcuts in the Firefox Browser](https://victorhckinthefreeworld.com/2026/12/01/modificar-atajos-de-teclado-firefox/)
[Victorhck's blog](https://victorhckinthefreeworld.com/) shows how to customize keyboard shortcuts in Firefox 161, including the new unassigned shortcut for copying the current tab's URL. The post walks through opening `about:keyboard`, finding the “Copy tab URL” action, and assigning a convenient combination such as Alt+C. It also reminds readers that the same screen can be used to edit other Firefox keyboard shortcuts.

## [Comparing Xterm Standard Colors and Web-Safe Colors](https://blog.geeko.jp/ribbon/3664)
The [openSUSE Japanese user group](https://blog.geeko.jp/) compares the 216-color cube used by xterm and `xterm-256color` terminals with the web-safe color palette. The post explains that xterm uses RGB steps of 0x00, 0x5f, 0x87, 0xaf, 0xd7 and 0xff, while web-safe colors use 0x00, 0x33, 0x66, 0x99, 0xcc and 0xff. By displaying both palettes, the author shows that xterm's early color steps create stronger differences than the web-safe palette.

## [OpenVINO 2026.5: New Frontiers for AI with GGUF, NPUs and 3-bit Quantization](https://assuntonerd.com.br/2026/11/30/openvino-2026-5-novas-fronteiras-da-ia-com-suporte-a-gguf-npus-e-quantizacao-de-3-bits/)
[Alessandro](https://assuntonerd.com.br/) reviews OpenVINO 2026.5, highlighting expanded GGUF support, experimental 3-bit weight compression, broader NPU execution and faster LLM generation techniques such as speculative decoding and prefix caching. The article covers new model support across CPUs, GPUs and NPUs, including multimodal, OCR, speech and reasoning models. It also notes the Brazilian contribution of Alessandro de Oliveira Faria, who is recognized in the official OpenVINO 2026.5 acknowledgements.

## [Warning from emacs (Warning on Startup)](https://blog.geeko.jp/ribbon/3656)
The [openSUSE Japanese user group](https://blog.geeko.jp/) explains a warning that appeared when starting emacs on Tumbleweed after updates related to lexical binding. The message asked for a `lexical-binding` cookie in files such as `.emacs`, `suse-start-apel.el` and `suse-start-ddskk.el`. The post shows that adding `;; -*- lexical-binding: t; -*-` at the top of the affected files suppresses the warning, while noting that the SUSE-provided site-lisp files may need packaging fixes.

## [openSUSE to get SUSEID Login](https://news.opensuse.org/2026/11/30/os-to-get-new-login/)
[openSUSE News](https://news.opensuse.org/) announces that openSUSE services will migrate to SUSEID, bringing single sign-on, multi-factor authentication and passkeys. Most users can keep their existing usernames and passwords, while the old identity system and self-service portal will be frozen on Dec. 6 and services will switch between Dec. 6 and 11. The post also explains that new registrations move to SUSEID on Dec. 8, the public OpenID provider at opensuse.org/openid will be shut down, and some services may be temporarily unavailable during the migration.

## [Why Keep Writing?](https://victorhckinthefreeworld.com/2026/11/29/por-que-seguir-escribiendo/)
[Victorhck's blog](https://victorhckinthefreeworld.com/) reflects on a Georg Christoph Lichtenberg aphorism about writing not to convince adversaries, but to irritate them, encourage supporters and show that one's position has not changed. Victorhck connects the quote, which he discovered through the humorist El Perich, to his own motivation for continuing to write. He also acknowledges that it is valid to stop writing when priorities or energy change, while hoping past writing can still plant seeds for others.

## [WXConsoleSpawner works very good.](https://nintyfan.wordpress.com/2026/11/27/wxconsolespawner-works-very-good/)
[Sławomir Lach's blog](https://nintyfan.wordpress.com/) introduces WXConsoleSpawner, a replacement for cui2gui that opens a console window when users click console executables from a graphical desktop. The project is aimed at cases where downloading an installer or command-line tool on GNU/Linux appears to do nothing because it expects a terminal. The post provides Tumbleweed and Leap installers, notes Plasma Wayland KIO integration, and gives examples of commands that can be launched through the KRunner-style workflow.

## [openSUSE Board Election 2026 Results: Martin, Jeff and Ihno Elected](https://news.opensuse.org/2026/11/27/os-board-election-results/)
[openSUSE News](https://news.opensuse.org/) reports that Martin Pluskal, Jeff Mahoney and Ihno Krumreich were elected to the openSUSE Board in the 2026 election. Out of 548 eligible members, 268 voted for a 48.9% turnout, with Martin receiving 207 votes, Jeff 197 and Ihno 164. The post also thanks all candidates, notes Jeff's planned transition out of the chair role while awaiting SUSE's appointment of a new chair, and invites volunteers to join the Election Committee.

## [Planet News Roundup](https://news.opensuse.org/2026/11/27/planet-roundup/)
[openSUSE News](https://news.opensuse.org/) publishes its weekly roundup of community posts from Nov. 20 - 26, highlighting three Tumbleweed snapshots for week 47 headlined by KDE Plasma 6.8.3, Linux Kernel 7.3.4, Mozilla Firefox 159.0.1 and systemd 262.2. The roundup also covers Agama's upcoming Model Context Protocol server, the return of Dolphin's column view, the freedesktop.org website refresh, syslog-ng 4.13 and a preview of Hack Week 26 projects. It rounds out the week with Mobile Linux Hackday #9 in Prague, GLM-5.4's loop architecture, upstream unit-test work and a Wild Horse Nine review.

View more blogs or learn to publish your own on [planet.opensuse.org](https://planet.opensuse.org).

<meta name="openSUSE, Open Source, development, Linux, secure operating systems, openSUSE, Tumbleweed, SUSEID, OpenVINO, Firefox" content="HTML,CSS,XML,JavaScript">
