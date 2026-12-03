---

author: Douglas DeMaio 
date: 2026-12-03 10:00:00+02:00
layout: post
image: /wp-content/uploads/2025/05/tw.png
license: CC-BY-SA-3.0
title: Tumbleweed Monthly Update - November 2026
categories:
- Announcements
- openSUSE
- Tumbleweed
- Slowroll
- MicroOS
tags:
- openSUSE 
- Tumbleweed 
- Developers 
- sysadmin 
- user 
- Open Source 
- rolling release 
- gamers 
- superuser 
- distrowatch 
- Linux 
- kernel 
- kernel-source 
- Mesa 
- graphics 
- KDE 
- Plasma 
- Frameworks 
- CVE 
- python 
- Power Users 
- Superuser 
- Firefox
- Git
- systemd
- OpenSSH
- GStreamer
- Qt6
- xen
- ghostscript
- GraphicsMagick
- busybox
- expat
- lvm2
- java-25-openjdk
- xfsprogs
- apache2
- php8
- Ruby
- poppler
- openssl
- gnutls
- rsync
- bluez
- clamav
- rsyslog
- openjdk
- PostgreSQL
- LibreOffice
- GIMP
- flatpak
- emacs
- GDM
- harfbuzz
- Qt

---

As [openSUSE Tumbleweed](https://get.opensuse.org/tumbleweed/) rolls through the shortened days of Fall, the month brought a steady stream of desktop releases, storage work and security fixes to this rolling release.

November was a busy month for both features and fixes as 23 snapshots landed throughout the month. [KDE Gear 26.08.3](https://kde.org/announcements/gear/26.08.3/) and the [KDE Plasma 6.8.3](https://kde.org/announcements/plasma/6/6.8.3/) with [KDE Frameworks 6.32.0](https://kde.org/announcements/frameworks/6/6.32.0/) pair arrived in two large snapshots, and [systemd](https://systemd.io/) crossed into the 262 series. [PostgreSQL](https://www.postgresql.org/) crossed to 19.0, [LibreOffice](https://www.libreoffice.org/) reached 26.8.3.1, [GIMP](https://www.gimp.org/) moved to 3.2.8 and [Qt](https://www.qt.io/product/qt6) 6.12.1 polished the toolkit under the desktop. The [Linux kernel](https://www.kernel.org/) advanced from 7.3.1 through 7.3.6 and [Mesa](https://www.mesa3d.org/) from 26.2.6 to 26.2.8, while a coordinated GNOME 51.2 round refreshed [GTK4](https://www.gtk.org/), [Nautilus](https://apps.gnome.org/Nautilus/) and [GNOME Music](https://apps.gnome.org/Music/). Storage received plenty of love with [xfsprogs](https://www.linuxfromscratch.org/blfs/view/svn/postlfs/xfsprogs.html) 7.3.0, [libblockdev](https://github.com/storaged-project/libblockdev) 3.6.0, [lvm2](https://sourceware.org/lvm2/) 2.03.44 and [cryptsetup](https://gitlab.com/cryptsetup/cryptsetup) CNSA compliance changes, while the security side stayed hot with big CVE batches in [PostgreSQL](https://www.postgresql.org/), [LibreOffice](https://www.libreoffice.org/), [sssd](https://sssd.io/), [rpm](https://rpm.org/) and others.

Be sure to roll back using [snapper](https://github.com/openSUSE/snapper) if any issues arise.

For more details on the change logs for the month, visit the [openSUSE Factory mailing list](https://lists.opensuse.org/archives/list/factory@lists.opensuse.org/).

## New Features and Enhancements

**[KDE Gear 26.08.3](https://kde.org/announcements/gear/26.08.3/)**: The November application release rolled into the Nov. 6 mega-snapshot, updating more than one hundred KDE applications in a single transaction. [Dolphin](https://apps.kde.org/dolphin/), [Spectacle](https://apps.kde.org/spectacle/), [Okular](https://okular.kde.org/) and the rest of the family picked up their usual round of crash and rendering fixes, which translates directly into a smoother day on the desktop. The [kio_audiocd](https://apps.kde.org/kio_audiocd/) and [libkcddb](https://invent.kde.org/libraries/libkcddb) components dropped their Qt5 builds in this round, and [shotwell](https://shotwell-project.org/) moved through 33.1 and 33.2. Anyone running a Plasma desktop gets this effectively for free with a normal `zypper dup`.

**[KDE Plasma 6.8.3](https://kde.org/announcements/plasma/6/6.8.3/) & [KDE Frameworks 6.32.0](https://kde.org/announcements/frameworks/6/6.32.0/)**: The monthly desktop refresh arrived together in the Nov. 16 mega-snapshot, which touched more than 130 KDE packages at once. Plasma 6.8.3 is a bugfix release across panels, plasmoids and the workspace shell, and [KWin](https://invent.kde.org/plasma/kwin) carried its usual stream of Wayland compositing corrections. Frameworks 6.32.0 refreshes nearly every library the desktop stands on, from [KIO](https://invent.kde.org/frameworks/kio) to [KTextEditor](https://invent.kde.org/frameworks/ktexteditor), and [kirigami-addons6](https://invent.kde.org/libraries/kirigami-addons) kept pace with a 1.16.1 update. It is the kind of release most users only notice as "things stopped misbehaving," which is exactly the point.

**[systemd](https://systemd.io/) 262.1 & 262.2**: The init system jumped a minor series mid-month, which matters because systemd sits under every service and boot on the machine. The 262 branch carries refreshed openSUSE patches, `sd-boot` updates, and keeps the `ukify` tooling that became fully supported when `systemd-pcrextend` and `systemd-measure` moved into udev during October. Behavior for everyday users is unchanged, and the release is a safe drop-in on any current Tumbleweed.

**[bluez](http://www.bluez.org/) 5.88**: The Bluetooth stack gained support for Shorter Connection Interval and Connection Subrating settings plus the new Channel Sounding interfaces used by recent Apple and Android hardware. The release also fixed UUID discovery filter matching and AVRCP responses on audio devices, and dropped the long-deprecated `gatttool` utility. Headphones, mice and keyboards simply pair and behave a bit better after the update.

**[cryptsetup](https://gitlab.com/cryptsetup/cryptsetup) CNSA compliance**: The disk encryption utilities now follow CNSA 1.0 and 2.0 requirements, which is good news for anyone handling US government-graded storage. `sha512` and `AES-256-XTS` became the new defaults for plain, LUKS1 and LUKS2 metadata, and the verity hash default moved to `sha512`. The one real-world caveat is intentional: plain-mode devices created with the older defaults must now be opened with explicit `--hash sha256 --key-size 256`, so existing volumes keep working but new behavior is documented.

**[xfsprogs](https://www.linuxfromscratch.org/blfs/view/svn/postlfs/xfsprogs.html) 7.3.0**: The XFS filesystem userspace tools enabled metadata directory trees by default in `mkfs` and added a configuration file preset tuned for the 2026 LTS kernel. New XFS filesystems organize their metadata better out of the box, which helps performance on large server volumes. Administrators creating new filesystems on big storage arrays will notice the difference.

**[libblockdev](https://github.com/storaged-project/libblockdev) 3.6.0**: The storage management library behind many desktop formatting tools gained pervasive encryption support on [s390](https://en.wikipedia.org/wiki/IBM_System/390) through `zkey` and loop functions that operate on already-open file descriptors to avoid races. It also fixed a command injection where NTFS and VFAT labels starting with a dash were interpreted as command-line options. [GNOME](https://www.gnome.org/) Disks and [udisks2](https://www.freedesktop.org/wiki/Software/udisks/) users benefit quietly from all of it.

**[GNU Project debugger](https://www.gnu.org/software/gdb/) 17.2 & [ddcutil](https://www.ddcutil.com/) 3.0.2**: The GNU debugger moved a major version, which mostly benefits developers compiling and stepping through the distributions own toolchain work on the new kernel and GCC branches. In the same snapshot, `ddcutil` moved to 3.0.2, so anyone steering external monitor brightness or color profiles over DDC/CI gets a fresh round of connection and hot-plug fixes. Neither change is visible day to day, and both keep the plumbing current.

**[PostgreSQL](https://www.postgresql.org/) 19.0 & 18.7**: The database server crossed a major version boundary with PostgreSQL 19.0, while the 18 branch received its 18.7 maintenance update in the same snapshot. The packaging also moved `/etc/sysconfig/postgresql` into the main package so the alternatives mechanism can select between server majors, which matters for anyone running several clusters on one host. Existing 18 clusters are not upgraded in place by a simple package update, so administrators should plan a `pg_upgrade` or dump-and-restore while new deployments start on 19. Database teams get a fresh major branch without losing the maintained 18 line.

**[LibreOffice](https://www.libreoffice.org/) 26.8.3.1**: The office suite moved to 26.8.3.1 with a long list of document-format and interface corrections plus two dozen CVE fixes. Impress no longer paints a master's picture placeholder on slides, comment-box cursors blink again, and Calc finds styles correctly when a search matches a single cell. The release also refreshes its bundled libraries and fixes a pile of smaller Writer, Draw and Math bugs that surface in daily editing. Anyone working with shared documents should update before opening files from untrusted sources, since the security fixes are part of the same release.

**[GIMP](https://www.gimp.org/) 3.2.8**: GIMP 3.2.8 smooths out the 3.2 branch with a stronger text tool for right-to-left languages, faster Preferences loading and a restored non-destructive Offset filter. ICO and CUR files now sort icons on load the same way they are sorted on export, and the screenshot plug-in copes better with HDR displays on Windows. Ten security fixes land alongside the usability work, most of them in image-format plug-ins. Photographers and designers get a more predictable editor without a workflow change.

**[GNOME](https://www.gnome.org/) 51.2 round**: The GNOME stack picked up a coordinated 51.2 wave in the Nov. 24 and Nov. 27 snapshots, led by [GTK4](https://www.gtk.org/) 4.24.2 and joined by [Nautilus](https://apps.gnome.org/Nautilus/), [gnome-control-center](https://gitlab.gnome.org/GNOME/gnome-control-center), [Orca](https://wiki.gnome.org/Projects/Orca) and [GNOME Music](https://apps.gnome.org/Music/) 51.0. GTK4 fixes a Wayland/GStreamer regression, several CSS parser memory-safety bugs and a floating-point crash when a monitor reports a zero refresh rate, while Music moved its interface to Blueprint and replaced GdkPixbuf with Glycin. Nautilus opens files that are slightly off screen again, GNOME Maps prioritizes city labels better, and the control center hides power devices it cannot reach. The result is a desktop that crashes less and reads more cleanly, especially on mixed-refresh-rate laptops and assistive setups.

**[Qt](https://www.qt.io/product/qt6) 6.12.1**: Qt 6.12.1 delivered the first point release on the 6.12 branch, touching base, declarative, multimedia, Wayland and the rest of the collection. The update folds in the touchpad-scrolling correction that had been carried as a downstream patch and drops two security patches now handled upstream. KDE Plasma and the many Qt-based desktop applications inherit the fixes through a normal `zypper dup`. Users mostly notice smoother scrolling and fewer toolkit regressions rather than new features.

**[GnuPG Made Easy](https://www.gnupg.org/related_software/gpgme/) 2.3.1 & [libksba](https://www.gnupg.org/software/libksba/index.html) 1.9.1**: The GnuPG stack moved toward post-quantum readiness with GPGME 2.3.1 and libksba 1.9.1. GPGME gained constants and backend mappings for ML-KEM, ML-DSA and Dilithium, while libksba added ML-DSA support as specified by RFC 9881 and can create and verify CMS signatures with it, plus read and write Composite ML-KEM keys. libksba also repaired an OCSP parser use-after-free and an out-of-bounds read in DN-to-string conversion. Developers building signing or certificate tooling get the new algorithms without waiting for a distribution-wide crypto overhaul.

**[HarfBuzz](https://github.com/harfbuzz/harfbuzz) 15.2.0**: HarfBuzz 15.2.0 speeds up `GSUB` and `GPOS` lookups, AAT kerning and UTF decoding while raising the default work limits so very complex fonts no longer hit them. The release fixes per-syllable lookups in long Myanmar text, GPOS mark attachment regressions, precomposed characters that stayed decomposed in Indic, Khmer, Myanmar and USE shaping, and several malformed-font crashes and hangs. It also adds support for CBDT format 19 bitmap glyphs and a font constructor for clients that install their own font functions. For most readers this simply means text in difficult scripts renders correctly and the desktop stays responsive while shaping it.

## Key Package Updates

**[Linux kernel](https://www.kernel.org/) 7.3.1, 7.3.2, 7.3.3, 7.3.4, 7.3.5 & 7.3.6**: The kernel advanced through six point releases across the month. Version 7.3.1 supplied 26 known CVE fixes covering the DAMON core, Bluetooth L2CAP channel handling, the full ftrace event filter suite, keyring hardening, `io_uring` waitid reference counting, and coredump RCU protection. Version 7.3.2 added six more `io_uring` fixes spanning ownership, hash poisoning, cancellation and task flooding, and 7.3.3 fixed Xen `blkback` and `netback` use-after-free bugs. Version 7.3.4 landed a large regular point-release batch with SCSI target cleanup work, 7.3.5 rounded out the middle of the month, and 7.3.6 closed November with 33 CVE fixes concentrated in ksmbd, the SMB client, nvmet, RDMA and a long sweep of driver use-after-free repairs. For most users this means fewer kernel panics under heavy I/O and better luck with virtualization and Wi-Fi, and the CVE details live in the Security Updates section.

**[Firefox](https://www.mozilla.org/firefox/) 158.0.1, 159.0.1 & 161.0**: The browser moved through three releases in the month's snapshots. Version 159.0.1 arrived with Mozilla Foundation Security Advisory 2026-123, a broad set of use-after-free, sandbox escape, privilege escalation and boundary condition fixes across the DOM, JavaScript, graphics and networking layers. The month closed with Firefox 161.0 and MFSA 2026-131, an even larger advisory with 41 fixes spanning WebGPU, WebRender, the JavaScript JIT, audio/video playback, networking and the editor. [mozilla-nss](https://developer.mozilla.org/en-US/docs/Mozilla/Projects/NSS) moved to 3.133 alongside the last release and dropped trust in the compromised eMudhra INF intermediate CA earlier in the month. Browsers are the most-attacked software on the desktop, so users should keep this one current.

**[Git](https://git-scm.com/) 2.56.1**: The version control tool shipped a security-focused release covering six CVEs, including remote code execution risks for recursive clones and memory corruption when a commit message carries more than two GPG signatures. `fast-import` also refuses its `rewrite-submodules` features by default. Developers who clone unfamiliar repositories should take this release promptly.

**[OpenSSH](https://www.openssh.com/) 10.6p2**: The secure shell implementation received its follow-up bugfix release on the 10.6 branch, keeping the deprecation work started in the 10.6p1 feature release that landed in October. No daily workflow changes are involved, and remote logins behave exactly as before. Server administrators should still apply it as part of routine rolling.

**[Mesa](https://www.mesa3d.org/) 26.2.6, 26.2.7 & 26.2.8**: The graphics stack moved through three bugfix releases on the 26.2 branch. Version 26.2.7 restored a lost `baselibs.conf` and superseded a set of accumulated [libclc](https://github.com/llvm/libclc) patches, keeping the OpenCL stack happy with newer LLVM, and 26.2.8 closed the month with another round of driver corrections. Gamers and anyone with hardware-accelerated graphics benefit from the usual stream of compiler and driver fixes. The [Mesa 26.2.6](https://docs.mesa3d.org/relnotes/26.2.6.html), [26.2.7](https://docs.mesa3d.org/relnotes/26.2.7.html) and [26.2.8](https://docs.mesa3d.org/relnotes/26.2.8.html) release notes have the specifics.

**[rsync](https://rsync.samba.org/) 3.5.2**: The synchronization utility crossed a release boundary and picked up the fix for [CVE-2026-119741](https://www.suse.com/security/cve/CVE-2026-119741.html), a heap buffer overflow in the shipped code. Anyone who rsyncs backups or mirrors data, which is most server operators, should grab this one.

**[lvm2](https://sourceware.org/lvm2/) 2.03.44**: The logical volume manager gained a new `io_uring` engine for device I/O, which can cut latency on busy storage systems. The update sits alongside the xfsprogs and libblockdev work to make November a quietly strong month for storage. Administrators with large logical volume setups see the benefit under load.

**[glibc](https://www.gnu.org/software/libc/) updates**: The C library, the layer under every single binary on the system, took several security and correctness updates through the month, including the fix for [CVE-2026-84243](https://www.suse.com/security/cve/CVE-2026-84243.html) that restricts path traversal in `intl` via the `LANGUAGE` environment variable. Because glibc is everywhere, updates to it get extra scrutiny from the reviewers, and this one rolled out cleanly.

**[apache2](https://httpd.apache.org/) 2.4.67 & 2.4.71**: The web server jumped two point releases, folding in security work across `mod_dav_fs`, `mod_userdir`, `mod_auth_digest`, `mod_http2`, `mod_vhost_alias` and `mod_md`, detailed under Security Updates. Web hosting and web application users find the update drops in without configuration changes. High-traffic sites get the biggest benefit from the `mod_http2` fix.

**[expat](https://libexpat.github.io/) 2.11.0**: The XML parser added 64-bit parsing entry points, the XML 1.0r5 name character set and several hardening fixes for malformed input. It also closed an out-of-bounds read in the unknown-encoding decoder, a UTF-16 surrogate bug and the `xmlwf -d` symlink-following issue that could create world-writable output. Applications that process untrusted XML, which is most of them, should take the update.

**[glib2](https://wiki.gnome.org/Projects/GLib) 2.90.2**: The base library under GNOME and much of the Linux desktop shipped a security-focused point release. It fixes a stack buffer overflow in `GRegex`, bounds GDBus client authentication input to prevent memory exhaustion, repairs a buffer overflow in `g_unix_socket_address_to_native` and addresses a Windows argument-injection flaw in `GWin32AppInfo`. It also resolves a `GNetworkMonitorNetlink` deadlock that could hang applications checking connectivity. Desktop stability improves quietly for everyone.

**[PipeWire](https://pipewire.org/) 1.6.12**: The multimedia server delivered an API- and ABI-compatible bugfix release with better v4l2 error handling, JACK threading fixes and tighter link permission checks. It fixes a crash when globals are destroyed during permission changes and a race in quick start/stop of the data loop. Webcam users and audio professionals get fewer surprises, and the pulse-server no longer picks monitor nodes as a default source.

**[Flatpak](https://flatpak.org/) 1.18.6**: The application sandbox closed two serious gaps: a malicious app, runtime or extension with `extra-data` could create setuid root files on the host during installation, and a malicious app could escape the sandbox by manipulating file-descriptor passing through `flatpak-portal`. Both fixes matter most to people who install software from third-party remotes, where an app cannot be assumed trustworthy. Desktop users who rely on Flathub or vendor remotes should take the update before installing anything new.

**[sssd](https://sssd.io/) 2.13.2**: The identity and authentication service closed 33 CVEs, including an authorization bypass through cross-domain username collision in HBAC evaluation and a long list of responder denial-of-service bugs. The fixes span the PAM, KCM, NSS and IdP paths, covering out-of-bounds reads during passkey parsing, unbounded cache growth, memory exhaustion and a retry loop during file-descriptor exhaustion. Any machine joined to FreeIPA, Active Directory or LDAP should update promptly, since these services sit on the login path.

**[cups](https://www.cups.org/) 2.4.20 security backports**: The print daemon picked up four fixes for its 2.4.20 package, including a crafted IPP job ticket that could crash `cupsd`, a double free in printer-class management, a NULL pointer dereference after a temporary printer is deleted and a denial of service through repeated IPP group tags. Print servers and shared office printers are the places these bugs surface, and the update needs no configuration changes. Home users with a single USB printer mostly inherit the hardening for free.

**[OpenSSL](https://www.openssl.org/) 3.5 jitterentropy fix**: The cryptography library stopped hard-wiring the jitterentropy seed source outside FIPS mode. Since the move to 3.5.0, every process had paid tens of milliseconds of CPU time to seed its DRBG, which added up for short-lived processes such as `sshd`, `sudo` and command-line tools. The `[random] seed` setting is honored again and defaults to `getrandom`, while the FIPS provider keeps using JITTER. Servers and desktops alike get a small but welcome latency improvement.

## Security Updates

### **[Linux kernel](https://www.kernel.org/) 7.3.1, 7.3.2, 7.3.3 & 7.3.6**:

- **[CVE-2026-99240](https://www.suse.com/security/cve/CVE-2026-99240.html)**: Fixes an error in the `damos_commit_quota_goal` path of the DAMON core.

- **[CVE-2026-99239](https://www.suse.com/security/cve/CVE-2026-99239.html)**: Makes the Bluetooth L2CAP code refuse `__l2cap_chan_add` if the channel is newer.

- **[CVE-2026-99238](https://www.suse.com/security/cve/CVE-2026-99238.html)**: Holds `trace_types_lock` while updating module references in tracing.

- **[CVE-2026-99237](https://www.suse.com/security/cve/CVE-2026-99237.html)**: Holds `trace_types_lock` while resetting last-iteration tracing state.

- **[CVE-2026-99236](https://www.suse.com/security/cve/CVE-2026-99236.html)**: Rejects incomplete event filter expressions in the tracing code.

- **[CVE-2026-99235](https://www.suse.com/security/cve/CVE-2026-99235.html)**: Saves the event file instead of the compiled filter expression in tracing.

- **[CVE-2026-99234](https://www.suse.com/security/cve/CVE-2026-99234.html)**: Unregisters field variable histograms when they are dropped in tracing.

- **[CVE-2026-99233](https://www.suse.com/security/cve/CVE-2026-99233.html)**: Verifies the `event_call` identity when working with a trace histogram.

- **[CVE-2026-99232](https://www.suse.com/security/cve/CVE-2026-99232.html)**: Fixes the syscall tracing fault handling.

- **[CVE-2026-99227](https://www.suse.com/security/cve/CVE-2026-99227.html)**: Prevents a cancel reference wrap in the `io_uring` waitid path.

- **[CVE-2026-99226](https://www.suse.com/security/cve/CVE-2026-99226.html)**: Removes an unnecessary owner dereference in the kernel keyring name lookup.

- **[CVE-2026-99225](https://www.suse.com/security/cve/CVE-2026-99225.html)**: Checks the authorization payload in the keyring `process_keys` path.

- **[CVE-2026-99224](https://www.suse.com/security/cve/CVE-2026-99224.html)**: Protects the key type name while describing a key.

- **[CVE-2026-99223](https://www.suse.com/security/cve/CVE-2026-99223.html)**: Keeps keyring instantiation index independent of the parent keyring reference.

- **[CVE-2026-99222](https://www.suse.com/security/cve/CVE-2026-99222.html)**: Protects the read method check against key type unregistration.

- **[CVE-2026-99245](https://www.suse.com/security/cve/CVE-2026-99245.html)**: Fixes a `key_reject_and_link` race with keyring instantiation.

- **[CVE-2026-99221](https://www.suse.com/security/cve/CVE-2026-99221.html)**: Returns immediately from trusted keys after a TPM failure.

- **[CVE-2026-99220](https://www.suse.com/security/cve/CVE-2026-99220.html)**: Rejects asymmetric trusted keys without identification.

- **[CVE-2026-99219](https://www.suse.com/security/cve/CVE-2026-99219.html)**: Initializes `modname` and offset in the ftrace `print_return` helper.

- **[CVE-2026-99218](https://www.suse.com/security/cve/CVE-2026-99218.html)**: Holds RCU when releasing a coredump-queued thread.

- **[CVE-2026-99244](https://www.suse.com/security/cve/CVE-2026-99244.html)**: Prevents `TIF_NOTIFY_SIGNAL` from being inherited inside a new pid namespace.

- **[CVE-2026-99231](https://www.suse.com/security/cve/CVE-2026-99231.html)**: Ensures the `io_uring` waitid path owns the request before clearing it.

- **[CVE-2026-99230](https://www.suse.com/security/cve/CVE-2026-99230.html)**: Stops an `io_uring` command from leaving list poison in the hash table.

- **[CVE-2026-99229](https://www.suse.com/security/cve/CVE-2026-99229.html)**: Stops `io_uring` wait from spinning on a stuck overflow list.

- **[CVE-2026-99228](https://www.suse.com/security/cve/CVE-2026-99228.html)**: Prevents the `io_uring` io-wq from losing a lazily-fired signal.

- **[CVE-2026-99255](https://www.suse.com/security/cve/CVE-2026-99255.html)**: Stops an `io_uring` io-wq from hiding a link from cancellation.

- **[CVE-2026-99254](https://www.suse.com/security/cve/CVE-2026-99254.html)**: Prevents the `io_uring` io-wq from flooding a cancelling task with task work.

- **[CVE-2026-99253](https://www.suse.com/security/cve/CVE-2026-99253.html)**: Rearms local work wakeups before an `io_uring` cancellation.

- **[CVE-2026-99544](https://www.suse.com/security/cve/CVE-2026-99544.html)**: Bounds-checks the shared ring buffer in the Hyper-V vmbus driver.

- **[CVE-2026-99541](https://www.suse.com/security/cve/CVE-2026-99541.html)**: Fixes an out-of-bounds read and cross-share confusion in ksmbd.

- **[CVE-2026-99540](https://www.suse.com/security/cve/CVE-2026-99540.html)**: Fixes parent dentry lifetime in ksmbd directory entry handling.

- **[CVE-2026-99539](https://www.suse.com/security/cve/CVE-2026-99539.html)**: Fixes a session reference leak on compounded requests in ksmbd.

- **[CVE-2026-99538](https://www.suse.com/security/cve/CVE-2026-99538.html)**: Makes ksmbd ignore network devices in other namespaces.

- **[CVE-2026-99537](https://www.suse.com/security/cve/CVE-2026-99537.html)**: Preserves unreadable named streams when opening files in ksmbd.

- **[CVE-2026-99536](https://www.suse.com/security/cve/CVE-2026-99536.html)**: Prevents session binding in compounded requests in ksmbd.

- **[CVE-2026-99535](https://www.suse.com/security/cve/CVE-2026-99535.html)**: Prevents share-root removal through empty paths in ksmbd.

- **[CVE-2026-99534](https://www.suse.com/security/cve/CVE-2026-99534.html)**: Prevents stale data from being written by ksmbd.

- **[CVE-2026-99533](https://www.suse.com/security/cve/CVE-2026-99533.html)**: Validates the AppInstanceId takeover target in ksmbd.

- **[CVE-2026-99532](https://www.suse.com/security/cve/CVE-2026-99532.html)**: Validates security descriptor offsets before use in ksmbd.

- **[CVE-2026-99531](https://www.suse.com/security/cve/CVE-2026-99531.html)**: Verifies the transform SessionId matches the destination in ksmbd.

- **[CVE-2026-99530](https://www.suse.com/security/cve/CVE-2026-99530.html)**: Serializes migration of newly forked processes in cgroup.

- **[CVE-2026-99529](https://www.suse.com/security/cve/CVE-2026-99529.html)**: Fixes a use-after-free in the b43 bcma removal path.

- **[CVE-2026-99528](https://www.suse.com/security/cve/CVE-2026-99528.html)**: Fixes a netns use-after-free in the SUNRPC GSS proxy write path.

- **[CVE-2026-99527](https://www.suse.com/security/cve/CVE-2026-99527.html)**: Fixes a use-after-free in the SPMI driver by holding the object reference.

- **[CVE-2026-99526](https://www.suse.com/security/cve/CVE-2026-99526.html)**: Fixes a use-after-free and information leak in the SMB client.

- **[CVE-2026-99525](https://www.suse.com/security/cve/CVE-2026-99525.html)**: Fixes a use-after-free in cifs_ses_add_channel().

- **[CVE-2026-99524](https://www.suse.com/security/cve/CVE-2026-99524.html)**: Fixes a use-after-free of a local reenqueue node in sched_ext.

- **[CVE-2026-99523](https://www.suse.com/security/cve/CVE-2026-99523.html)**: Fixes a DMABUF use-after-free during uverbs unregistration.

- **[CVE-2026-99522](https://www.suse.com/security/cve/CVE-2026-99522.html)**: Fixes a use-after-free in the irdma driver removal path.

- **[CVE-2026-99521](https://www.suse.com/security/cve/CVE-2026-99521.html)**: Fixes a use-after-free in the RapidIO mport character device.

- **[CVE-2026-99520](https://www.suse.com/security/cve/CVE-2026-99520.html)**: Fixes a use-after-free when closing PPS generators.

- **[CVE-2026-99519](https://www.suse.com/security/cve/CVE-2026-99519.html)**: Fixes a use-after-free of the perf domain in the EM netlink code.

- **[CVE-2026-99518](https://www.suse.com/security/cve/CVE-2026-99518.html)**: Fixes a use-after-free on unregister in the x86 Asus WMI driver.

- **[CVE-2026-99517](https://www.suse.com/security/cve/CVE-2026-99517.html)**: Fixes a use-after-free of the old registrant in nvmet.

- **[CVE-2026-99516](https://www.suse.com/security/cve/CVE-2026-99516.html)**: Fixes a use-after-free in nvmet-fc login creation.

- **[CVE-2026-99515](https://www.suse.com/security/cve/CVE-2026-99515.html)**: Fixes an event queue use-after-free in iommufd.

- **[CVE-2026-99514](https://www.suse.com/security/cve/CVE-2026-99514.html)**: Fixes a superblock use-after-free in Landlock on release.

- **[CVE-2026-99513](https://www.suse.com/security/cve/CVE-2026-99513.html)**: Fixes a use-after-free in the lockd retry path.

- **[CVE-2026-99512](https://www.suse.com/security/cve/CVE-2026-99512.html)**: Fixes a use-after-free in the au0828 media driver bulk timeout.

- **[CVE-2026-99511](https://www.suse.com/security/cve/CVE-2026-99511.html)**: Fixes a use-after-free in the cx23885 media driver.

- **[CVE-2026-99510](https://www.suse.com/security/cve/CVE-2026-99510.html)**: Fixes a use-after-free in the hackrf media driver allocation path.

### **[PostgreSQL](https://www.postgresql.org/) 19.0 & 18.7**:

- **[CVE-2026-6460](https://www.suse.com/security/cve/CVE-2026-6460.html)**: Adds defenses against problems caused by altering composite types concurrently with operations on data of those types.

- **[CVE-2026-116306](https://www.suse.com/security/cve/CVE-2026-116306.html)**: Copes with concurrent rowtype changes in ExecEvalFieldStore[De]Form().

- **[CVE-2026-116329](https://www.suse.com/security/cve/CVE-2026-116329.html)**: Guards against malicious alteration of a table while a statistics import function is running on it.

- **[CVE-2026-16237](https://www.suse.com/security/cve/CVE-2026-16237.html)**: Enforces view row visibility in INSERT ... ON CONFLICT.

- **[CVE-2026-120146](https://www.suse.com/security/cve/CVE-2026-120146.html)**: Aligns REASSIGN OWNED's caller-privilege checks with ALTER ... OWNER TO's checks.

- **[CVE-2026-116310](https://www.suse.com/security/cve/CVE-2026-116310.html)**: Fixes a use-after-free in COPY FROM ON_ERROR reporting.

- **[CVE-2026-116332](https://www.suse.com/security/cve/CVE-2026-116332.html)**: Disallows closing a portal that is still being set up.

- **[CVE-2026-120143](https://www.suse.com/security/cve/CVE-2026-120143.html)**: Forcibly closes portals associated with transition tables at the end of the trigger function.

- **[CVE-2026-116304](https://www.suse.com/security/cve/CVE-2026-116304.html)**: Fixes a race condition leading to use-after-free in shared tupledesc management.

- **[CVE-2026-120152](https://www.suse.com/security/cve/CVE-2026-120152.html)**: Fixes a use-after-free in pg_show_all_settings().

- **[CVE-2026-120150](https://www.suse.com/security/cve/CVE-2026-120150.html)**: Fixes a use-after-free in expanded-record domain constraint checking.

- **[CVE-2026-116328](https://www.suse.com/security/cve/CVE-2026-116328.html)**: Prevents memory corruption after a large allocation in a generation memory context is freed.

- **[CVE-2026-116315](https://www.suse.com/security/cve/CVE-2026-116315.html)**: Fixes a buffer overrun in tsvector_delete().

- **[CVE-2026-116317](https://www.suse.com/security/cve/CVE-2026-116317.html)**: Fixes a buffer overrun in ts_rank_cd().

- **[CVE-2026-116321](https://www.suse.com/security/cve/CVE-2026-116321.html)**: Prevents construction of invalid name values via element assignment.

- **[CVE-2026-116327](https://www.suse.com/security/cve/CVE-2026-116327.html)**: Treats application of a leaky function to a CaseTestExpr or internal Param node as leaky.

- **[CVE-2026-116331](https://www.suse.com/security/cve/CVE-2026-116331.html)**: Avoids generating an index-based plan for an aggregate whose input and output types don't match.

- **[CVE-2026-116322](https://www.suse.com/security/cve/CVE-2026-116322.html)**: Delays processing of cancel request packets until it's safe to handle them.

- **[CVE-2026-116312](https://www.suse.com/security/cve/CVE-2026-116312.html)**: Avoids inserting the wrong tuple into a trigger transition table in a MERGE that does an INSERT followed by an UPDATE.

- **[CVE-2026-116335](https://www.suse.com/security/cve/CVE-2026-116335.html)**: Checks that commutator and negator operator pairs return the same data type.

- **[CVE-2026-116336](https://www.suse.com/security/cve/CVE-2026-116336.html)**: Prevents functions in index predicates and expressions from breaking REINDEX CONCURRENTLY by manipulating the indexes.

- **[CVE-2026-6467](https://www.suse.com/security/cve/CVE-2026-6467.html)**: Prevents corrupting a newly-installed extension by renaming its target schema during CREATE EXTENSION or by installing it into a temporary schema.

- **[CVE-2026-120153](https://www.suse.com/security/cve/CVE-2026-120153.html)**: Rejects more unsafe names in extension script substitutions.

- **[CVE-2026-116303](https://www.suse.com/security/cve/CVE-2026-116303.html)**: Checks EXECUTE privilege before calling cast functions within to_json() and other conversion-to-JSON code.

- **[CVE-2026-116311](https://www.suse.com/security/cve/CVE-2026-116311.html)**: Prevents DROP OWNED BY from changing row-level security policies on tables that the current user does not own.

- **[CVE-2026-116316](https://www.suse.com/security/cve/CVE-2026-116316.html)**: Disallows security-restricted operations from creating types in temporary schemas.

- **[CVE-2026-120149](https://www.suse.com/security/cve/CVE-2026-120149.html)**: Avoids out-of-bounds accesses in FDW batch inserts.

- **[CVE-2026-116333](https://www.suse.com/security/cve/CVE-2026-116333.html)**: Avoids out-of-bounds reads in parallel btree scans with array keys.

- **[CVE-2026-120144](https://www.suse.com/security/cve/CVE-2026-120144.html)**: Replaces the type cache's in_progress_list mechanism with something simpler and safer.

- **[CVE-2026-120148](https://www.suse.com/security/cve/CVE-2026-120148.html)**: Refuses to create extended statistics on expressions of transient types.

- **[CVE-2026-120145](https://www.suse.com/security/cve/CVE-2026-120145.html)**: Rejects system catalogs as logical replication targets.

- **[CVE-2026-120154](https://www.suse.com/security/cve/CVE-2026-120154.html)**: Checks ON CONFLICT target row against RLS policies before applying user quals.

- **[CVE-2026-14661](https://www.suse.com/security/cve/CVE-2026-14661.html)**: Validates all connection options in replication subscriptions and contrib/dblink.

- **[CVE-2026-120142](https://www.suse.com/security/cve/CVE-2026-120142.html)**: Handles dropped columns safely while comparing row types.

- **[CVE-2026-18447](https://www.suse.com/security/cve/CVE-2026-18447.html)**: Disallows declaring SQL functions as returning type "any".

- **[CVE-2026-120139](https://www.suse.com/security/cve/CVE-2026-120139.html)**: Hardens more memory-size calculations against integer overflow.

- **[CVE-2026-120141](https://www.suse.com/security/cve/CVE-2026-120141.html)**: Fixes a type confusion in set-returning functions that return RECORD, when materialized in a query's target list.

- **[CVE-2026-120151](https://www.suse.com/security/cve/CVE-2026-120151.html)**: Copes with concurrent rowtype changes in PL/pgSQL record field assignment.

- **[CVE-2026-116326](https://www.suse.com/security/cve/CVE-2026-116326.html)**: Adds support for tied Perl objects in PL/Perl and associated contrib modules.

- **[CVE-2026-116309](https://www.suse.com/security/cve/CVE-2026-116309.html)**: Fixes a type confusion in PL/Perl's get_perl_array_ref().

- **[CVE-2026-116320](https://www.suse.com/security/cve/CVE-2026-116320.html)**: Fixes a use-after-free in scans of Perl arrays and hashes.

- **[CVE-2026-116319](https://www.suse.com/security/cve/CVE-2026-116319.html)**: Fixes a use-after-free in plperl_return_next_internal().

- **[CVE-2026-116307](https://www.suse.com/security/cve/CVE-2026-116307.html)**: In PL/Perl, fixes a use-after-free triggered by releasing a prepared query that is being executed.

- **[CVE-2026-116323](https://www.suse.com/security/cve/CVE-2026-116323.html)**: Fixes use-after-free hazards in re-entrant use of PL/Tcl.

- **[CVE-2026-120147](https://www.suse.com/security/cve/CVE-2026-120147.html)**: Rejects re-entrant use of contrib/dblink.

- **[CVE-2026-116308](https://www.suse.com/security/cve/CVE-2026-116308.html)**: In contrib/dict_int, returns NULL for zero-length tokens.

- **[CVE-2026-116325](https://www.suse.com/security/cve/CVE-2026-116325.html)**: Ensures that reindexdb correctly quotes index names it is dealing with.

- **[CVE-2026-116313](https://www.suse.com/security/cve/CVE-2026-116313.html)**: Uses fully-qualified operator names in vacuumdb.

- **[CVE-2026-116318](https://www.suse.com/security/cve/CVE-2026-116318.html)**: Ensures that pg_dump quotes NOT NULL constraint names correctly.

### **[webkitgtk3](https://webkitgtk.org/) & [webkitgtk4](https://webkitgtk.org/) 2.54.3**:

- **[CVE-2026-112615](https://www.suse.com/security/cve/CVE-2026-112615.html)**: Addresses a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112623](https://www.suse.com/security/cve/CVE-2026-112623.html)**: Resolves a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112626](https://www.suse.com/security/cve/CVE-2026-112626.html)**: Patches a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112637](https://www.suse.com/security/cve/CVE-2026-112637.html)**: Corrects a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112639](https://www.suse.com/security/cve/CVE-2026-112639.html)**: Addresses a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112640](https://www.suse.com/security/cve/CVE-2026-112640.html)**: Resolves a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112651](https://www.suse.com/security/cve/CVE-2026-112651.html)**: Patches a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112653](https://www.suse.com/security/cve/CVE-2026-112653.html)**: Corrects a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112654](https://www.suse.com/security/cve/CVE-2026-112654.html)**: Addresses a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112655](https://www.suse.com/security/cve/CVE-2026-112655.html)**: Resolves a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112666](https://www.suse.com/security/cve/CVE-2026-112666.html)**: Patches a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112673](https://www.suse.com/security/cve/CVE-2026-112673.html)**: Corrects a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112684](https://www.suse.com/security/cve/CVE-2026-112684.html)**: Addresses a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112686](https://www.suse.com/security/cve/CVE-2026-112686.html)**: Resolves a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112693](https://www.suse.com/security/cve/CVE-2026-112693.html)**: Patches a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-112695](https://www.suse.com/security/cve/CVE-2026-112695.html)**: Corrects a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-113897](https://www.suse.com/security/cve/CVE-2026-113897.html)**: Addresses a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-113901](https://www.suse.com/security/cve/CVE-2026-113901.html)**: Resolves a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-113903](https://www.suse.com/security/cve/CVE-2026-113903.html)**: Patches a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-113904](https://www.suse.com/security/cve/CVE-2026-113904.html)**: Corrects a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-86973](https://www.suse.com/security/cve/CVE-2026-86973.html)**: Addresses a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-86974](https://www.suse.com/security/cve/CVE-2026-86974.html)**: Resolves a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-86985](https://www.suse.com/security/cve/CVE-2026-86985.html)**: Patches a security vulnerability in the WebKitGTK browser engine.

- **[CVE-2026-86986](https://www.suse.com/security/cve/CVE-2026-86986.html)**: Corrects a security vulnerability in the WebKitGTK browser engine.

### **[LibreOffice](https://www.libreoffice.org/) 26.8.3.1**:

- **[CVE-2026-100101](https://www.suse.com/security/cve/CVE-2026-100101.html)**: Addresses a security vulnerability in the office suite.

- **[CVE-2026-101351](https://www.suse.com/security/cve/CVE-2026-101351.html)**: Resolves a security vulnerability in the office suite.

- **[CVE-2026-101352](https://www.suse.com/security/cve/CVE-2026-101352.html)**: Patches a security vulnerability in the office suite.

- **[CVE-2026-101353](https://www.suse.com/security/cve/CVE-2026-101353.html)**: Corrects a security vulnerability in the office suite.

- **[CVE-2026-101892](https://www.suse.com/security/cve/CVE-2026-101892.html)**: Addresses a security vulnerability in the office suite.

- **[CVE-2026-101929](https://www.suse.com/security/cve/CVE-2026-101929.html)**: Resolves a security vulnerability in the office suite.

- **[CVE-2026-101930](https://www.suse.com/security/cve/CVE-2026-101930.html)**: Patches a security vulnerability in the office suite.

- **[CVE-2026-101933](https://www.suse.com/security/cve/CVE-2026-101933.html)**: Corrects a security vulnerability in the office suite.

- **[CVE-2026-104007](https://www.suse.com/security/cve/CVE-2026-104007.html)**: Addresses a security vulnerability in the office suite.

- **[CVE-2026-104692](https://www.suse.com/security/cve/CVE-2026-104692.html)**: Resolves a security vulnerability in the office suite.

- **[CVE-2026-104920](https://www.suse.com/security/cve/CVE-2026-104920.html)**: Patches a security vulnerability in the office suite.

- **[CVE-2026-104933](https://www.suse.com/security/cve/CVE-2026-104933.html)**: Corrects a security vulnerability in the office suite.

- **[CVE-2026-108169](https://www.suse.com/security/cve/CVE-2026-108169.html)**: Addresses a security vulnerability in the office suite.

- **[CVE-2026-18563](https://www.suse.com/security/cve/CVE-2026-18563.html)**: Resolves a security vulnerability in the office suite.

- **[CVE-2026-18564](https://www.suse.com/security/cve/CVE-2026-18564.html)**: Patches a security vulnerability in the office suite.

- **[CVE-2026-18565](https://www.suse.com/security/cve/CVE-2026-18565.html)**: Corrects a security vulnerability in the office suite.

- **[CVE-2026-18566](https://www.suse.com/security/cve/CVE-2026-18566.html)**: Addresses a security vulnerability in the office suite.

- **[CVE-2026-84234](https://www.suse.com/security/cve/CVE-2026-84234.html)**: Resolves a security vulnerability in the office suite.

- **[CVE-2026-84443](https://www.suse.com/security/cve/CVE-2026-84443.html)**: Patches a security vulnerability in the office suite.

- **[CVE-2026-87932](https://www.suse.com/security/cve/CVE-2026-87932.html)**: Corrects a security vulnerability in the office suite.

- **[CVE-2026-97892](https://www.suse.com/security/cve/CVE-2026-97892.html)**: Addresses a security vulnerability in the office suite.

- **[CVE-2026-97894](https://www.suse.com/security/cve/CVE-2026-97894.html)**: Resolves a security vulnerability in the office suite.

- **[CVE-2026-97999](https://www.suse.com/security/cve/CVE-2026-97999.html)**: Patches a security vulnerability in the office suite.

- **[CVE-2026-98100](https://www.suse.com/security/cve/CVE-2026-98100.html)**: Corrects a security vulnerability in the office suite.

### **[GIMP](https://www.gimp.org/) 3.2.8**:

- **[CVE-2026-106061](https://www.suse.com/security/cve/CVE-2026-106061.html)**: Bounds allocation during XMC import.

- **[CVE-2026-106062](https://www.suse.com/security/cve/CVE-2026-106062.html)**: Fixes an out-of-bounds write in the DDS plug-in.

- **[CVE-2026-106063](https://www.suse.com/security/cve/CVE-2026-106063.html)**: Adds bounds checks for DICOM export.

- **[CVE-2026-119528](https://www.suse.com/security/cve/CVE-2026-119528.html)**: Sets a proper bound for the PSD resource header.

- **[CVE-2026-90948](https://www.suse.com/security/cve/CVE-2026-90948.html)**: Addresses a security issue in a GIMP image-format plug-in.

- **[CVE-2026-90949](https://www.suse.com/security/cve/CVE-2026-90949.html)**: Resolves a security issue in a GIMP image-format plug-in.

- **[CVE-2026-92248](https://www.suse.com/security/cve/CVE-2026-92248.html)**: Patches a security issue in a GIMP image-format plug-in.

- **[CVE-2026-96543](https://www.suse.com/security/cve/CVE-2026-96543.html)**: Corrects a security issue in a GIMP image-format plug-in.

- **[CVE-2026-96544](https://www.suse.com/security/cve/CVE-2026-96544.html)**: Addresses a security issue in a GIMP image-format plug-in.

- **[CVE-2026-96545](https://www.suse.com/security/cve/CVE-2026-96545.html)**: Resolves a security issue in a GIMP image-format plug-in.

### **[sssd](https://sssd.io/) 2.13.2**:

- **[CVE-2026-104032](https://www.suse.com/security/cve/CVE-2026-104032.html)**: Fixes a denial of service via unprivileged autofs cache invalidation.

- **[CVE-2026-104030](https://www.suse.com/security/cve/CVE-2026-104030.html)**: Fixes a denial of service due to out-of-bounds read during passkey parsing.

- **[CVE-2026-104042](https://www.suse.com/security/cve/CVE-2026-104042.html)**: Fixes a denial of service via out-of-bounds read in PAM responder.

- **[CVE-2026-104044](https://www.suse.com/security/cve/CVE-2026-104044.html)**: Fixes a denial of service via crafted passkey Kerberos authentication request.

- **[CVE-2026-88252](https://www.suse.com/security/cve/CVE-2026-88252.html)**: Fixes a denial of service via responder connection retry loop during file descriptor exhaustion.

- **[CVE-2026-104048](https://www.suse.com/security/cve/CVE-2026-104048.html)**: Fixes an authorization bypass via cross-domain username collision in HBAC evaluation.

- **[CVE-2026-104035](https://www.suse.com/security/cve/CVE-2026-104035.html)**: Fixes a denial of service via memory exhaustion in KCM responder.

- **[CVE-2026-80048](https://www.suse.com/security/cve/CVE-2026-80048.html)**: Fixes a denial of service due to excessive memory preallocation.

- **[CVE-2026-104041](https://www.suse.com/security/cve/CVE-2026-104041.html)**: Fixes a denial of service via unbounded negative cache growth.

- **[CVE-2026-104046](https://www.suse.com/security/cve/CVE-2026-104046.html)**: Fixes a denial of service via unbounded memory consumption in IdP pre-authentication requests.

- **[CVE-2026-104047](https://www.suse.com/security/cve/CVE-2026-104047.html)**: Fixes an information disclosure via unsanitized search filters in Microsoft Entra ID lookups.

- **[CVE-2026-90462](https://www.suse.com/security/cve/CVE-2026-90462.html)**: Addresses a fail-open in the LDAP ppolicy access check that allowed continued authorization.

- **[CVE-2026-90995](https://www.suse.com/security/cve/CVE-2026-90995.html)**: Fixes a NULL pointer dereference in the PAM responder.

- **[CVE-2026-90994](https://www.suse.com/security/cve/CVE-2026-90994.html)**: Fixes an out-of-bounds read in PAM v1 parser.

- **[CVE-2026-90996](https://www.suse.com/security/cve/CVE-2026-90996.html)**: Fixes a zero-length request body underflow in the NSS responder.

- **[CVE-2026-90463](https://www.suse.com/security/cve/CVE-2026-90463.html)**: Fixes an out-of-bounds read in the NSS service request parsers.

- **[CVE-2026-104038](https://www.suse.com/security/cve/CVE-2026-104038.html)**: Fixes a denial of service via missing SID extension in certificate mapping.

- **[CVE-2026-104036](https://www.suse.com/security/cve/CVE-2026-104036.html)**: Fixes a denial of service due to out-of-bounds write in NFS idmap plugin.

- **[CVE-2026-104039](https://www.suse.com/security/cve/CVE-2026-104039.html)**: Fixes a denial of service due to stale connection state reuse in PAM GSSAPI responder.

- **[CVE-2026-92821](https://www.suse.com/security/cve/CVE-2026-92821.html)**: Fixes an access control bypass due to premature LDAP access rule evaluation.

- **[CVE-2026-104033](https://www.suse.com/security/cve/CVE-2026-104033.html)**: Fixes an access control bypass due to improper LDAP shadow expiration check.

- **[CVE-2026-104043](https://www.suse.com/security/cve/CVE-2026-104043.html)**: Fixes a denial of service via undersized packet parsing in NSS responder.

- **[CVE-2026-104045](https://www.suse.com/security/cve/CVE-2026-104045.html)**: Fixes a denial of service via race condition in autofs responder.

- **[CVE-2026-104037](https://www.suse.com/security/cve/CVE-2026-104037.html)**: Fixes a denial of service due to packet length underflow in autofs responder.

- **[CVE-2026-104029](https://www.suse.com/security/cve/CVE-2026-104029.html)**: Fixes a denial of service due to out-of-bounds read in autofs responder.

- **[CVE-2026-104031](https://www.suse.com/security/cve/CVE-2026-104031.html)**: Fixes a denial of service via memory exhaustion in autofs responder.

- **[CVE-2026-68744](https://www.suse.com/security/cve/CVE-2026-68744.html)**: Fixes NSS initgroups packet heap disclosure.

- **[CVE-2026-68742](https://www.suse.com/security/cve/CVE-2026-68742.html)**: Fixes unvalidated address lengths in NSS responder packet parsing can cause a heap out-of-bounds read.

- **[CVE-2026-68743](https://www.suse.com/security/cve/CVE-2026-68743.html)**: Fixes PAM responder out-of-bounds read via unchecked auth_token_length in protocol v1.

- **[CVE-2026-12610](https://www.suse.com/security/cve/CVE-2026-12610.html)**: Fixes a use-after-free during p11_child processing in the PAM responder.

- **[CVE-2026-14476](https://www.suse.com/security/cve/CVE-2026-14476.html)**: Fixes GPO cache path traversal via unsanitized gPCFileSysPath.

- **[CVE-2026-14474](https://www.suse.com/security/cve/CVE-2026-14474.html)**: Warns when a SUDO provider LDAP search falls back to root DN.

- **[CVE-2026-87853](https://www.suse.com/security/cve/CVE-2026-87853.html)**: Fixes IDP provider cross-user impersonation.

### **[cups](https://www.cups.org/)**:

- **[CVE-2026-107655](https://www.suse.com/security/cve/CVE-2026-107655.html)**: Stops a crafted IPP job ticket from crashing the print daemon and causing a temporary denial of service.

- **[CVE-2026-107886](https://www.suse.com/security/cve/CVE-2026-107886.html)**: Fixes a double free in printer-class management through CUPS-Add-Modify-Class and CUPS-Delete-Class.

- **[CVE-2026-107888](https://www.suse.com/security/cve/CVE-2026-107888.html)**: Fixes a NULL pointer dereference in cupsdCheckJobs after a temporary printer is deleted.

- **[CVE-2026-107890](https://www.suse.com/security/cve/CVE-2026-107890.html)**: Prevents a denial of service through repeated IPP group tags in job-creation requests.

### **[flatpak](https://flatpak.org/) 1.18.6**:

- **[CVE-2026-133842](https://www.suse.com/security/cve/CVE-2026-133842.html)**: Stops a malicious app, runtime or extension with extra-data from creating setuid root files on the host.

- **[CVE-2026-133845](https://www.suse.com/security/cve/CVE-2026-133845.html)**: Stops a malicious app from escaping the sandbox by manipulating file-descriptor passing through flatpak-portal.

### **[git](https://git-scm.com/) 2.56.1**:

- **[CVE-2026-111760](https://www.suse.com/security/cve/CVE-2026-111760.html)**: Fixes recursive clones being susceptible to remote code execution.

- **[CVE-2026-113408](https://www.suse.com/security/cve/CVE-2026-113408.html)**: Corrects a server advertising an unborn HEAD with path traversal in the ref backend.

- **[CVE-2026-114467](https://www.suse.com/security/cve/CVE-2026-114467.html)**: Fixes stack memory corruption when a commit message carries more than two GPG signatures.

- **[CVE-2026-114469](https://www.suse.com/security/cve/CVE-2026-114469.html)**: Corrects the patch-size check for binary patches, preventing out-of-bounds reads.

- **[CVE-2026-105437](https://www.suse.com/security/cve/CVE-2026-105437.html)**: Prevents heap corruption from buffer overflow when merging huge conflicts.

- **[CVE-2026-114466](https://www.suse.com/security/cve/CVE-2026-114466.html)**: Disallows `rewrite-submodules` features by default in `fast-import`.

### **[glibc](https://www.gnu.org/software/libc/)**:

- **[CVE-2026-84243](https://www.suse.com/security/cve/CVE-2026-84243.html)**: Restricts path traversal in `intl` when using the `LANGUAGE` environment variable.

- **[CVE-2026-100290](https://www.suse.com/security/cve/CVE-2026-100290.html)**: Fixes a double free after allocation failure in `regcomp` and `regexec`.

- **[CVE-2026-115819](https://www.suse.com/security/cve/CVE-2026-115819.html)**: Fixes a double null terminator in wide `scanf` `%s` and `%[` conversions.

- **[CVE-2026-121758](https://www.suse.com/security/cve/CVE-2026-121758.html)**: Fixes ISO-2022-CN-EXT shift-out handling without a designation.

- **[CVE-2026-124024](https://www.suse.com/security/cve/CVE-2026-124024.html)**: Fixes IBM1390/IBM1399 encoders reading past input bounds.

### **[apache2](https://httpd.apache.org/)**:

- **[CVE-2026-93546](https://www.suse.com/security/cve/CVE-2026-93546.html)**: Fixes a `mod_dav_fs` namespace overflow.

- **[CVE-2026-79768](https://www.suse.com/security/cve/CVE-2026-79768.html)**: Fixes `mod_userdir` information disclosure via path equivalence.

- **[CVE-2026-73637](https://www.suse.com/security/cve/CVE-2026-73637.html)**: Fixes a `mod_auth_digest` DoS from a use-after-free.

- **[CVE-2026-73636](https://www.suse.com/security/cve/CVE-2026-73636.html)**: Fixes a `mod_auth_digest` one-time-nonce replay attack.

- **[CVE-2026-119618](https://www.suse.com/security/cve/CVE-2026-119618.html)**: Fixes `mod_http2` heap corruption and remote code execution in `assign_headers`.

- **[CVE-2026-109163](https://www.suse.com/security/cve/CVE-2026-109163.html)**: Fixes a `mod_vhost_alias` one-byte stack buffer overwrite.

- **[CVE-2026-106023](https://www.suse.com/security/cve/CVE-2026-106023.html)**: Fixes a `mod_md` NULL pointer dereference leading to a child process crash.

### **[php8](https://www.php.net/) 8.5.13**:

- **[CVE-2026-129474](https://www.suse.com/security/cve/CVE-2026-129474.html)**: Fixes a use-after-free in magic method backtraces that can lead to remote code execution.

- **[CVE-2026-129182](https://www.suse.com/security/cve/CVE-2026-129182.html)**: Fixes a use-after-free via repopulation of the `last_fatal_error_backtrace` global.

- **[CVE-2026-129538](https://www.suse.com/security/cve/CVE-2026-129538.html)**: Fixes an out-of-bounds read and write during PHP-CGI `PATH_INFO` correction.

- **[CVE-2026-129496](https://www.suse.com/security/cve/CVE-2026-129496.html)**: Fixes a timezone cache use-after-free that can lead to remote code execution.

- **[CVE-2026-129501](https://www.suse.com/security/cve/CVE-2026-129501.html)**: Fixes a double free during DOM XML serialization.

- **[CVE-2026-129291](https://www.suse.com/security/cve/CVE-2026-129291.html)**: Fixes a PHP-FPM epoll use-after-free that can lead to local privilege escalation.

- **[CVE-2026-129289](https://www.suse.com/security/cve/CVE-2026-129289.html)**: Fixes PHP-FPM request smuggling through an unread HTTP request body.

- **[CVE-2026-129438](https://www.suse.com/security/cve/CVE-2026-129438.html)**: Fixes a PHP-FPM status endpoint XSS via unescaped user data.

### **[python313](https://www.python.org/) 3.13.17 & 3.13.18**:

- **[CVE-2026-114583](https://www.suse.com/security/cve/CVE-2026-114583.html)**: Rejects `tarfile` link members whose path resolves to the destination directory itself.

- **[CVE-2026-115557](https://www.suse.com/security/cve/CVE-2026-115557.html)**: Distrusts compromised eMudhra intermediate CA keys in the `ssl` module's denylist.

- **[CVE-2026-12345](https://www.suse.com/security/cve/CVE-2026-12345.html)**: Prevents `tempfile.TemporaryDirectory` cleanup from following replaced symlinks outside the tree.

- **[CVE-2026-103995](https://www.suse.com/security/cve/CVE-2026-103995.html)**: Validates `http.client` Content-Length and chunk size.

- **[CVE-2026-116566](https://www.suse.com/security/cve/CVE-2026-116566.html)**: Rejects null bytes in `socket.getaddrinfo()` host and port.

### **[openssl-3](https://www.openssl.org/)**:

- **[CVE-2026-88823](https://www.suse.com/security/cve/CVE-2026-88823.html)**: Fixes AES-GCM-SIV treating a zero-length AAD update as a reset and discarding previously supplied AAD.

- **[CVE-2026-88822](https://www.suse.com/security/cve/CVE-2026-88822.html)**: Avoids returning uninitialized stack data in `BIO_dgram_detect_peer_addr()` during QUIC address detection.

- **[CVE-2026-124709](https://www.suse.com/security/cve/CVE-2026-124709.html)**: Garbage-collects deleted QUIC streams whose receive part is terminal.

- **[CVE-2026-35190](https://www.suse.com/security/cve/CVE-2026-35190.html)**: Fixes an out-of-bounds read of `suiteb_curves[]` in TLS 1.3 key_share selection.

### **[gnutls](https://www.gnutls.org/)**:

- **[CVE-2026-95184](https://www.suse.com/security/cve/CVE-2026-95184.html)**: Enforces `directoryName` name constraints that a CA could previously bypass to issue certificates for any subject DN.

- **[CVE-2026-88648](https://www.suse.com/security/cve/CVE-2026-88648.html)**: Checks excluded `msUPN` and `SRVName` otherName name constraints that were never validated.

### **[krb5](https://web.mit.edu/kerberos/) 1.22.3**:

- **[CVE-2026-111423](https://www.suse.com/security/cve/CVE-2026-111423.html)**: Fixes a logic error in the PAC server checksum check.

- **[CVE-2026-71199](https://www.suse.com/security/cve/CVE-2026-71199.html)**: Checks unkeyed checksums when validating CAMMAC verifiers.

- **[CVE-2026-107884](https://www.suse.com/security/cve/CVE-2026-107884.html)**: Checks the `lockdown_keys` attribute for kadmind password changes.

- **[CVE-2026-118380](https://www.suse.com/security/cve/CVE-2026-118380.html)**: Uses the verified RPCSEC_GSS service type to wrap and unwrap messages.

- **[CVE-2026-112322](https://www.suse.com/security/cve/CVE-2026-112322.html)**: Disables the AUTH_GSSAPI server auth flavor unless explicitly allowed.

- **[CVE-2026-40355](https://www.suse.com/security/cve/CVE-2026-40355.html)**: Fixes a NegoEx parsing vulnerability.

- **[CVE-2026-40356](https://www.suse.com/security/cve/CVE-2026-40356.html)**: Fixes a NegoEx parsing vulnerability.

- **[CVE-2026-11850](https://www.suse.com/security/cve/CVE-2026-11850.html)**: Prevents read overruns in kdb-ldap.

- **[CVE-2026-71200](https://www.suse.com/security/cve/CVE-2026-71200.html)**: Fixes null-pointer dereferences and read overruns in KDC components.

- **[CVE-2026-107364](https://www.suse.com/security/cve/CVE-2026-107364.html)**: Fixes null-pointer dereferences and read overruns in the KDC.

- **[CVE-2026-112321](https://www.suse.com/security/cve/CVE-2026-112321.html)**: Fixes null-pointer dereferences and read overruns in the libgssrpc bindings.

- **[CVE-2026-112323](https://www.suse.com/security/cve/CVE-2026-112323.html)**: Additional memory checks and hardening.

- **[CVE-2026-112314](https://www.suse.com/security/cve/CVE-2026-112314.html)**: Additional memory checks and hardening.

- **[CVE-2026-112315](https://www.suse.com/security/cve/CVE-2026-112315.html)**: Additional memory checks and hardening.

- **[CVE-2026-112316](https://www.suse.com/security/cve/CVE-2026-112316.html)**: Additional memory checks and hardening.

- **[CVE-2026-112317](https://www.suse.com/security/cve/CVE-2026-112317.html)**: Additional memory checks and hardening.

- **[CVE-2026-112318](https://www.suse.com/security/cve/CVE-2026-112318.html)**: Additional memory checks and hardening.

- **[CVE-2026-112319](https://www.suse.com/security/cve/CVE-2026-112319.html)**: Additional memory checks and hardening.

- **[CVE-2026-112320](https://www.suse.com/security/cve/CVE-2026-112320.html)**: Additional memory checks and hardening.

- **[CVE-2026-119079](https://www.suse.com/security/cve/CVE-2026-119079.html)**: Fixes null-pointer dereferences and read overruns in the `libkrb5support` path.

### **[rsyslog](https://www.rsyslog.com/) & [amavisd-new](https://www.amavis.org/) 2.15.0**:

- **[CVE-2026-93404](https://www.suse.com/security/cve/CVE-2026-93404.html)**: Fixes an SQL injection in the `omclickhouse` output module.

- **[CVE-2026-129829](https://www.suse.com/security/cve/CVE-2026-129829.html)**: Fixes an `imuxsock` system timestamp out-of-bounds issue.

- **[CVE-2026-129830](https://www.suse.com/security/cve/CVE-2026-129830.html)**: Fixes the `imuxsock` TAG parser out-of-bounds issue.

- **[CVE-2026-129831](https://www.suse.com/security/cve/CVE-2026-129831.html)**: Fixes the `imuxsock` PRI digit accumulation.

- **[CVE-2026-132145](https://www.suse.com/security/cve/CVE-2026-132145.html)**: Fixes an authentication bypass in the `omdtls` output module.

- **[CVE-2026-129832](https://www.suse.com/security/cve/CVE-2026-129832.html)**: Fixes a local denial-of-service issue.

- **[CVE-2026-129833](https://www.suse.com/security/cve/CVE-2026-129833.html)**: Fixes the `mmanon` embedded IPv4-in-IPv6 anonymization.

- **[CVE-2026-129834](https://www.suse.com/security/cve/CVE-2026-129834.html)**: Hardens the local DTLS handshake restrictions.

- **[CVE-2026-129835](https://www.suse.com/security/cve/CVE-2026-129835.html)**: Hardens the local DTLS handshake restrictions.

- **[CVE-2026-129836](https://www.suse.com/security/cve/CVE-2026-129836.html)**: Fixes an incomplete `imdtls` handshake.

- **[CVE-2026-129837](https://www.suse.com/security/cve/CVE-2026-129837.html)**: Fixes a weekday formatting crash.

- **[CVE-2026-129838](https://www.suse.com/security/cve/CVE-2026-129838.html)**: Fixes an `imuxsock` trusted property assertion failure.

- **[CVE-2026-129839](https://www.suse.com/security/cve/CVE-2026-129839.html)**: Fixes the template JSON escaping defect.

### **[java-25-openjdk](https://openjdk.org/) 25.0.5.1**:

- **[CVE-2026-114938](https://www.suse.com/security/cve/CVE-2026-114938.html)**: Improves Base64 handling.

- **[CVE-2026-114939](https://www.suse.com/security/cve/CVE-2026-114939.html)**: Hardens Kerberos tickets.

- **[CVE-2026-114940](https://www.suse.com/security/cve/CVE-2026-114940.html)**: Hardens TLS client connections.

- **[CVE-2026-114941](https://www.suse.com/security/cve/CVE-2026-114941.html)**: Hardens integer compression.

- **[CVE-2026-114942](https://www.suse.com/security/cve/CVE-2026-114942.html)**: Hardens vector masks.

- **[CVE-2026-114943](https://www.suse.com/security/cve/CVE-2026-114943.html)**: Hardens JFR event handling.

- **[CVE-2026-114944](https://www.suse.com/security/cve/CVE-2026-114944.html)**: Hardens JMX connections.

- **[CVE-2026-114945](https://www.suse.com/security/cve/CVE-2026-114945.html)**: Strengthens `StringBuilder` checks.

- **[CVE-2026-114946](https://www.suse.com/security/cve/CVE-2026-114946.html)**: Hardens loop handling.

- **[CVE-2026-114947](https://www.suse.com/security/cve/CVE-2026-114947.html)**: Hardens TLS connections.

### **[ghostscript](https://ghostscript.com/) & [GraphicsMagick](http://www.graphicsmagick.org/)**:

- **[CVE-2026-125396](https://www.suse.com/security/cve/CVE-2026-125396.html)**: Fixes a Type 1 font-loader `.forceput` save/restore use-after-free that yields native read/write under `-dSAFER`.

- **[CVE-2026-112922](https://www.suse.com/security/cve/CVE-2026-112922.html)**: Fixes an out-of-bounds read in `shade_next_color` via mesh shading index overflow.

- **[CVE-2026-116149](https://www.suse.com/security/cve/CVE-2026-116149.html)**: Fixes GraphicsMagick memory corruption via a crafted bzip2-compressed image.

### **[xen](https://xenproject.org/) 4.22.0_08 & 4.22.0_10**:

- **[CVE-2024-21963](https://www.suse.com/security/cve/CVE-2024-21963.html)**: Fixes an AMD IOMMU out-of-bounds device table read (XSA-524).

- **[CVE-2024-36350](https://www.suse.com/security/cve/CVE-2024-36350.html)**: Mitigates the Transient Scheduler Attacks vulnerability on AMD Zen processors, extended to Zen 5 and covering the new TSA-Fill variant (XSA-525).

- **[CVE-2024-36357](https://www.suse.com/security/cve/CVE-2024-36357.html)**: Mitigates the Transient Scheduler Attacks vulnerability, alongside CVE-2026-0004 as part of XSA-525.

### **[xorg-x11-server](https://www.x.org/) & [libfontenc](https://www.x.org/)**:

- **[CVE-2026-109920](https://www.suse.com/security/cve/CVE-2026-109920.html)**: Always initializes the FreeType strike index, preventing an off-by-one out-of-bounds read.

- **[CVE-2026-109909](https://www.suse.com/security/cve/CVE-2026-109909.html)**: Rejects negative skip counts in PCF font parsing `BufFileRawSkip`.

- **[CVE-2026-109908](https://www.suse.com/security/cve/CVE-2026-109908.html)**: Fixes a heap out-of-bounds write in the `libfontenc` `setCode` function.

### **[libblockdev](https://github.com/storaged-project/libblockdev), [ModemManager](https://www.freedesktop.org/wiki/Software/ModemManager/) & [PackageKit](https://www.freedesktop.org/software/PackageKit/)**:

- **[CVE-2026-111581](https://www.suse.com/security/cve/CVE-2026-111581.html)**: Fixes libblockdev treating NTFS and VFAT labels starting with a dash as command-line options.

- **[CVE-2026-95622](https://www.suse.com/security/cve/CVE-2026-95622.html)**: ModemManager stops asserting when handling 8-bit and reserved encodings.

- **[CVE-2026-104619](https://www.suse.com/security/cve/CVE-2026-104619.html)**: PackageKit's zypp backend adds version checks when updating packages.

- **[CVE-2026-104620](https://www.suse.com/security/cve/CVE-2026-104620.html)**: PackageKit's zypp backend sanitizes RPM tag names to prevent path traversal in temp files.

### **[rpm](https://rpm.org/)**:

- **[CVE-2026-84837](https://www.suse.com/security/cve/CVE-2026-84837.html)**: Fixes command injection in `rpmbuild -t`.

- **[CVE-2026-78367](https://www.suse.com/security/cve/CVE-2026-78367.html)**: Fixes command injection in `rpmbuild`.

- **[CVE-2026-84233](https://www.suse.com/security/cve/CVE-2026-84233.html)**: Fixes command injection in `rpmuncompress`.

- **[CVE-2026-84838](https://www.suse.com/security/cve/CVE-2026-84838.html)**: Fixes command injection in `rpmuncompress`.

- **[CVE-2026-95519](https://www.suse.com/security/cve/CVE-2026-95519.html)**: Drops macro expansion from the manifest parser.

- **[CVE-2026-95520](https://www.suse.com/security/cve/CVE-2026-95520.html)**: Verifies symlink size in cpio files.

- **[CVE-2026-103242](https://www.suse.com/security/cve/CVE-2026-103242.html)**: Fixes the `hex2binv` memory overwrite with i18n string types.

- **[CVE-2026-95521](https://www.suse.com/security/cve/CVE-2026-95521.html)**: Fixes the `rpmRelocateSrpmFileList` basename expansion.

### **[clamav](https://www.clamav.net/)**:

- **[CVE-2026-76411](https://www.suse.com/security/cve/CVE-2026-76411.html)**: Fixes URL canonicalization length accounting that could write beyond a stack buffer while scanning crafted email with full-hash phishing database entries loaded.

- **[CVE-2026-76414](https://www.suse.com/security/cve/CVE-2026-76414.html)**: Bounds CHM directory traversal to prevent cyclic directory data from causing an infinite scan loop.

- **[CVE-2026-76415](https://www.suse.com/security/cve/CVE-2026-76415.html)**: Fixes yC executable unpacker offset validation that could underflow and read beyond a heap buffer.

- **[CVE-2026-76416](https://www.suse.com/security/cve/CVE-2026-76416.html)**: Validates InstallShield file table counts and offsets and applies scan time limits to prevent malformed archives from pinning a scan worker.

- **[CVE-2026-76417](https://www.suse.com/security/cve/CVE-2026-76417.html)**: Fixes OLE2 property traversal recursion accounting to prevent stack exhaustion.

- **[CVE-2026-76421](https://www.suse.com/security/cve/CVE-2026-76421.html)**: Validates LZX match offsets to prevent a malformed CHM archive from causing an out-of-bounds heap write.

- **[CVE-2026-76422](https://www.suse.com/security/cve/CVE-2026-76422.html)**: Fixes Rust-to-C logging so rendered messages are passed as data rather than as C format strings.

- **[CVE-2026-76430](https://www.suse.com/security/cve/CVE-2026-76430.html)**: Bounds UPX decompression and PE rebuilding output to prevent out-of-bounds heap writes.

- **[CVE-2026-76515](https://www.suse.com/security/cve/CVE-2026-76515.html)**: Bounds OLE2 directory-chain traversal and applies scan time limits to prevent excessive CPU use.

- **[CVE-2026-76516](https://www.suse.com/security/cve/CVE-2026-76516.html)**: Enforces file-count and scan-size limits before XAR extraction writes to prevent exhausting temporary storage.

### **[perl-JSON-XS](https://metacpan.org/dist/JSON-XS) / [perl-Cpanel-JSON-XS](https://metacpan.org/dist/Cpanel-JSON-XS)**:

- **[CVE-2026-129113](https://www.suse.com/security/cve/CVE-2026-129113.html)**: Resets the incremental parser offset properly, fixing memory corruption.

- **[CVE-2026-129114](https://www.suse.com/security/cve/CVE-2026-129114.html)**: Makes `json_sv_grow` allocate space for the trailing null byte.

- **[CVE-2026-129115](https://www.suse.com/security/cve/CVE-2026-129115.html)**: Prevents FREEZE method calls from moving the stack and causing a use-after-free.

- **[CVE-2026-124536](https://www.suse.com/security/cve/CVE-2026-124536.html)**: Makes the incremental parser detect embedded NUL characters.

- **[CVE-2026-124539](https://www.suse.com/security/cve/CVE-2026-124539.html)**: Tightens recursion limits in tag decoding.

- **[CVE-2026-124540](https://www.suse.com/security/cve/CVE-2026-124540.html)**: Fixes a stack overflow in tag decoding.

- **[CVE-2026-124541](https://www.suse.com/security/cve/CVE-2026-124541.html)**: Addresses additional memory handling defects.

- **[CVE-2026-134876](https://www.suse.com/security/cve/CVE-2026-134876.html)**: Frees the temporary encoding name when input starts with a UTF-16 or UTF-32 BOM.

- **[CVE-2026-134877](https://www.suse.com/security/cve/CVE-2026-134877.html)**: Frees enclosing arrays and hashes when a THAW method dies with allow_tags.

- **[CVE-2026-134878](https://www.suse.com/security/cve/CVE-2026-134878.html)**: Frees enclosing object member keys when a JSON filter or THAW callback dies.

- **[CVE-2026-134879](https://www.suse.com/security/cve/CVE-2026-134879.html)**: Frees the string copy and overloaded object when encode_str fails on malformed UTF-8.

### **[dnsmasq](https://thekelleys.org.uk/dnsmasq/doc.html)**:

- **[CVE-2026-93006](https://www.suse.com/security/cve/CVE-2026-93006.html)**: Stops the TFTP server serving the wrong file contents because a recently used transfer cache is not invalidated when a transfer finishes.

- **[CVE-2026-93007](https://www.suse.com/security/cve/CVE-2026-93007.html)**: Addresses the TCP DNS service using a small fixed pool of child processes without a receive timeout on client connections.

- **[CVE-2026-93008](https://www.suse.com/security/cve/CVE-2026-93008.html)**: Stops records for the CNAME target from being cached without checking that they belong to the responding server's zone.

- **[CVE-2026-93009](https://www.suse.com/security/cve/CVE-2026-93009.html)**: Fixes an out-of-bounds read in the DHCPv6 FQDN option parser.

- **[CVE-2026-93011](https://www.suse.com/security/cve/CVE-2026-93011.html)**: Fixes a one-byte heap overflow of a name buffer in the DNSSEC validator.

- **[CVE-2026-133730](https://www.suse.com/security/cve/CVE-2026-133730.html)**: Fixes a use-after-free of the relay header in `relay_upstream6()` when a large DHCPv6 message causes the output buffer to be reallocated.

### **[busybox](https://busybox.net/)**:

- **[CVE-2026-124737](https://www.suse.com/security/cve/CVE-2026-124737.html)**: Fixes a TFTP client heap buffer overflow on fallback to the default block size.

### **[expat](https://libexpat.github.io/)**:

- **[CVE-2026-124317](https://www.suse.com/security/cve/CVE-2026-124317.html)**: Fixes an out-of-bounds read in the unknown encoding converter.

- **[CVE-2026-128241](https://www.suse.com/security/cve/CVE-2026-128241.html)**: Prevents `xmlwf -d` from following symlinks and producing 0666 output files.

- **[CVE-2026-134703](https://www.suse.com/security/cve/CVE-2026-134703.html)**: Checks the correct unit in the UTF-16 endianness converter when a window ends with a high surrogate, keeping malformed input away from the character data and default handlers.

### **[sqlite3](https://www.sqlite.org/index.html)**:

- **[CVE-2026-119586](https://www.suse.com/security/cve/CVE-2026-119586.html)**: Prevents arbitrary command execution via dot-commands smuggled through `sqlite_schema.sql` into the `.recover` output.

### **[diffutils](https://www.gnu.org/software/diffutils/)**:

- **[CVE-2026-53910](https://www.suse.com/security/cve/CVE-2026-53910.html)**: Fixes a heap-based buffer overflow due to signed integer overflow in line mapping.

### **[evince](https://wiki.gnome.org/Apps/Evince)**:

- **[CVE-2026-63729](https://www.suse.com/security/cve/CVE-2026-63729.html)**: Fixes a use-after-free in the synctex parser.

### **[netpbm](http://netpbm.sourceforge.net/)**:

- **[CVE-2026-112276](https://www.suse.com/security/cve/CVE-2026-112276.html)**: Fixes arbitrary memory access in `rasttopnm` when the color index is not in the color map.

### **[ruby4.0](https://www.ruby-lang.org/) 4.0.10**:

- **[GHSA-34m4-m9fh-gqp5](https://github.com/ruby/ruby/security/advisories/GHSA-34m4-m9fh-gqp5)**: Fixes a one-byte heap buffer overflow in string case conversion that can allow remote code execution with a crafted string.

- **[GHSA-7x2q-68qv-6p8x](https://github.com/ruby/ruby/security/advisories/GHSA-7x2q-68qv-6p8x)**: Fixes a double free in regular expression compilation that can allow remote code execution with attacker-controlled patterns.

- **[GHSA-87fm-7w84-j2px](https://github.com/ruby/ruby/security/advisories/GHSA-87fm-7w84-j2px)**: Fixes an integer overflow in string case conversion causing a heap-based buffer overflow.

- **[GHSA-wpqw-5qxg-m68r](https://github.com/ruby/ruby/security/advisories/GHSA-wpqw-5qxg-m68r)**: Fixes an out-of-bounds read in case-insensitive regular expression matching.

- **[GHSA-3p8q-wmhx-vm2w](https://github.com/ruby/ruby/security/advisories/GHSA-3p8q-wmhx-vm2w)**: Fixes a heap buffer overflow in regular expression compilation caused by an integer overflow.

- **[GHSA-7whj-cfh7-xgm4](https://github.com/ruby/ruby/security/advisories/GHSA-7whj-cfh7-xgm4)**: Fixes a heap buffer overflow in `Regexp#to_s` that may allow information disclosure or remote code execution.

- **[GHSA-pvgc-g7gj-pv6h](https://github.com/ruby/ruby/security/advisories/GHSA-pvgc-g7gj-pv6h)**: Fixes an out-of-bounds read in case-insensitive backreference matching that can disclose memory contents or crash the process.

### **[libheif](https://github.com/strukturag/libheif) 1.23.7**:

- **[GHSA-xwcv-cp39-m2w4](https://github.com/strukturag/libheif/security/advisories/GHSA-xwcv-cp39-m2w4)**: Fixes an out-of-bounds read in the OpenH264 decoder plugin when an unparseable AVC SPS was still handed to the decoder.

- **[GHSA-jx54-6rm6-2cgj](https://github.com/strukturag/libheif/security/advisories/GHSA-jx54-6rm6-2cgj)**: Closes the AV1 coded-size check bypass through an OBU without a size field.

- **[GHSA-fpr5-xpfr-vcq3](https://github.com/strukturag/libheif/security/advisories/GHSA-fpr5-xpfr-vcq3)**: Closes another AV1 coded-size check bypass through the UVLC reader stopping after 20 leading zero bits.

- **[GHSA-35mc-3887-rr37](https://github.com/strukturag/libheif/security/advisories/GHSA-35mc-3887-rr37)**: Fixes a heap use-after-free when grid tiles are decoded in parallel and share one coded input image.

- **[GHSA-hpg4-g2gc-pq42](https://github.com/strukturag/libheif/security/advisories/GHSA-hpg4-g2gc-pq42)**: Fixes a heap buffer overflow when padding an image to a size larger in one dimension and smaller in the other.

- **[GHSA-9rpf-2x22-78m9](https://github.com/strukturag/libheif/security/advisories/GHSA-9rpf-2x22-78m9)**: Stops `heif_context_encode_thumbnail()` returning success without setting the handle, which freed uninitialized or stale pointers.

- **[GHSA-48p4-gj45-w9v6](https://github.com/strukturag/libheif/security/advisories/GHSA-48p4-gj45-w9v6)**: Adds a pixel budget for parses of derived images that decode a large image repeatedly, fixing CPU exhaustion with crafted grids.

- **[GHSA-2g6j-vhr6-6wrj](https://github.com/strukturag/libheif/security/advisories/GHSA-2g6j-vhr6-6wrj)**: Limits the number of coded pictures decoded per image item or sequence sample to prevent CPU exhaustion.

- **[GHSA-7qm8-hj35-269r](https://github.com/strukturag/libheif/security/advisories/GHSA-7qm8-hj35-269r)**: Restricts repeated transformations in `iden` chains to prevent quadratic CPU time when decoding.

- **[GHSA-hhg3-fxg7-3gxw](https://github.com/strukturag/libheif/security/advisories/GHSA-hhg3-fxg7-3gxw)**: Removes the regeneration of color profiles per `colr` association that let crafted files exhaust CPU while opening.

- **[GHSA-73j7-gvm9-x8q6](https://github.com/strukturag/libheif/security/advisories/GHSA-73j7-gvm9-x8q6)**: Limits samples decoded without output in sequence decoding to prevent minutes-long calls.

- **[GHSA-74mj-m37q-h3q9](https://github.com/strukturag/libheif/security/advisories/GHSA-74mj-m37q-h3q9)**: Avoids quadratic CPU time when opening files with a `moov` box by no longer scanning `stsc` entries linearly.

- **[GHSA-fxf7-wc37-p2cx](https://github.com/OpenMPT/openmpt/security/advisories/GHSA-fxf7-wc37-p2cx)**: [libopenmpt](https://lib.openmpt.org/) fixes a possible heap out-of-bounds write when loading SymMOD files containing WAV IMA ADPCM samples.

### **[gpgme](https://www.gnupg.org/related_software/gpgme/) 2.3.1**:

- **[CVE-2026-129975](https://www.suse.com/security/cve/CVE-2026-129975.html)**: Fixes a double free in the status-line read code.

### **[popt](https://rpm5.org/)**:

- **[CVE-2026-18739](https://www.suse.com/security/cve/CVE-2026-18739.html)**: Fixes an off-by-one error in poptStuffArgs().

- **[CVE-2026-18743](https://www.suse.com/security/cve/CVE-2026-18743.html)**: Fixes reallocation in poptConfigFileToString().

- **[CVE-2026-18839](https://www.suse.com/security/cve/CVE-2026-18839.html)**: Fixes various buffer overflows in popt --help printing.

### **[libsoup2](https://gitlab.gnome.org/GNOME/libsoup.git)**:

- **[CVE-2026-3099](https://www.suse.com/security/cve/CVE-2026-3099.html)**: Fixes Digest authentication bypass and replay attacks by tracking nonces and the nonce count.

- **[CVE-2026-66337](https://www.suse.com/security/cve/CVE-2026-66337.html)**: Fixes a heap buffer overread from an integer underflow in soup_filter_input_stream_read_until().

### **[python-pypdf](https://pypdf.readthedocs.io/) 7.1.1**:

- **[CVE-2026-134364](https://www.suse.com/security/cve/CVE-2026-134364.html)**: Applies image size limits more strictly and determines buffer sizes from the actual bytes per pixel.

- **[CVE-2026-134366](https://www.suse.com/security/cve/CVE-2026-134366.html)**: Blocks not strictly increasing offsets in object streams.

- **[CVE-2026-134367](https://www.suse.com/security/cve/CVE-2026-134367.html)**: Makes file identifiers non-deterministic and limits XFA form decoding work.

### **[python-tornado6](https://www.tornadoweb.org/) 6.6.1**:

- **[CVE-2026-126347](https://www.suse.com/security/cve/CVE-2026-126347.html)**: Fixes additional open redirects in RedirectHandler, addslash and removeslash.

### **[salt](https://saltproject.io/)**:

- **[CVE-2026-82397](https://www.suse.com/security/cve/CVE-2026-82397.html)**: Prevents an unauthenticated request body with millions of separator-delimited fields from stalling the event loop.

- **[CVE-2026-91991](https://www.suse.com/security/cve/CVE-2026-91991.html)**: Completes the cookie attribute injection fix that allowed a validation bypass through capitalized parameters.

- **[CVE-2026-103261](https://www.suse.com/security/cve/CVE-2026-103261.html)**: Limits the number of query-string fields accepted by HTTPServerRequest.

- **[CVE-2026-103262](https://www.suse.com/security/cve/CVE-2026-103262.html)**: Bounds memory accumulation in CurlAsyncHTTPClient.

- **[CVE-2026-103263](https://www.suse.com/security/cve/CVE-2026-103263.html)**: Stops StaticFileHandler from following symbolic links inside the static root.

- **[CVE-2026-115927](https://www.suse.com/security/cve/CVE-2026-115927.html)**: Fixes a denial of service in chunked transfer-encoding processing.

- **[CVE-2026-116577](https://www.suse.com/security/cve/CVE-2026-116577.html)**: Fixes a denial of service through obsolete HTTP header line folding.

- **[CVE-2026-116578](https://www.suse.com/security/cve/CVE-2026-116578.html)**: Fixes an open redirect in RedirectHandler URL templates.

### **[libraw](https://www.libraw.org/) 0.22.3**:

- **[CVE-2026-88387](https://www.suse.com/security/cve/CVE-2026-88387.html)**: Fixes a possible index overrun in the CRX decoder on damaged files.

- **[CVE-2026-135167](https://www.suse.com/security/cve/CVE-2026-135167.html)**: Fixes a heap out-of-bounds read in HuffTable::len().

- **[CVE-2026-135177](https://www.suse.com/security/cve/CVE-2026-135177.html)**: Fixes an out-of-bounds read in LibRaw::pentax_4shot_load_raw().

### **[emacs](https://www.gnu.org/software/emacs/)**:

- **[CVE-2026-131959](https://www.suse.com/security/cve/CVE-2026-131959.html)**: Prevents arbitrary code execution through crafted directory-local configuration.

### **[gdm](https://wiki.gnome.org/Projects/GDM) 51.2 & [gnome-remote-desktop](https://gitlab.gnome.org/GNOME/gnome-remote-desktop) 51.1**:

- **[CVE-2026-132858](https://www.suse.com/security/cve/CVE-2026-132858.html)**: Fixes an authentication bypass in GDM and creates remote displays with the updated permissions.

- **[CVE-2026-133445](https://www.suse.com/security/cve/CVE-2026-133445.html)**: Fixes a privilege escalation during reauthentication.

- **[CVE-2026-96541](https://www.suse.com/security/cve/CVE-2026-96541.html)**: Fixes a connection-throttling denial of service in gnome-remote-desktop.

### **[glib2](https://wiki.gnome.org/Projects/GLib) 2.90.2**:

- **[CVE-2026-102038](https://www.suse.com/security/cve/CVE-2026-102038.html)**: Fixes Windows argument injection in GWin32AppInfo through post-quote backslash rewriting.

### **[qt6](https://www.qt.io/product/qt6) 6.12.1**:

- **[CVE-2026-105924](https://www.suse.com/security/cve/CVE-2026-105924.html)**: Addresses a security vulnerability in Qt Base.

- **[CVE-2026-100140](https://www.suse.com/security/cve/CVE-2026-100140.html)**: Addresses a security vulnerability in Qt5Compat.

### **[uriparser](https://uriparser.github.io/) 1.0.3**:

- **[CVE-2026-48841](https://www.suse.com/security/cve/CVE-2026-48841.html)**: Protects ComposeQueryEngine from an integer overflow.

### **[tree-sitter](https://tree-sitter.github.io/tree-sitter/) 0.27.2**:

- **[CVE-2026-104855](https://www.suse.com/security/cve/CVE-2026-104855.html)**: Updates the bundled wasmtime WebAssembly runtime past the vulnerable release.

- **[CVE-2026-126407](https://www.suse.com/security/cve/CVE-2026-126407.html)**: Updates the bundled wasmtime WebAssembly runtime past the vulnerable release.

### **[fltk](https://www.fltk.org/)**:

- **[CVE-2026-135433](https://www.suse.com/security/cve/CVE-2026-135433.html)**: Fixes a heap buffer overflow in Fl_BMP_Image::load_bmp_().

### **[cpio](https://www.gnu.org/software/cpio/)**:

- **[CVE-2026-126820](https://www.suse.com/security/cve/CVE-2026-126820.html)**: Addresses a security vulnerability in the cpio archive tools.

- **[CVE-2026-126831](https://www.suse.com/security/cve/CVE-2026-126831.html)**: Addresses a security vulnerability in the cpio archive tools.

### **[libeot](https://github.com/umanwizard/libeot)**:

- **[CVE-2026-132999](https://www.suse.com/security/cve/CVE-2026-132999.html)**: Fixes a security issue in the Embedded OpenType parser.

Users are advised to update to the latest versions to mitigate these vulnerabilities.

## Conclusion

November kept Tumbleweed's cadence with KDE's [Gear](https://kde.org/announcements/gear/26.08.3/), [Plasma](https://kde.org/announcements/plasma/6/6.8.3/) and [Frameworks](https://kde.org/announcements/frameworks/6/6.32.0/) refreshes, a new [systemd](https://systemd.io/) minor series and a strong slate of storage updates in [xfsprogs](https://www.linuxfromscratch.org/blfs/view/svn/postlfs/xfsprogs.html), [lvm2](https://sourceware.org/lvm2/) and [cryptsetup](https://gitlab.com/cryptsetup/cryptsetup). Security work leaned into the browser, server and desktop stack, with [Firefox](https://www.mozilla.org/firefox/), [PostgreSQL](https://www.postgresql.org/), [LibreOffice](https://www.libreoffice.org/), [sssd](https://sssd.io/), [rpm](https://rpm.org/), [apache2](https://httpd.apache.org/), [php8](https://www.php.net/), [rsyslog](https://www.rsyslog.com/) and the [kernel](https://www.kernel.org/) all carrying sizable CVE batches. The month also closed out the GNOME 51.2 desktop refresh and brought [Qt](https://www.qt.io/product/qt6) 6.12.1 and [Mesa](https://www.mesa3d.org/) 26.2.8 into place for the KDE and graphics crowds. Go ahead with a `zypper dup`,  reboot into the new 7.3.6 kernel, and tell others to give [Tumbleweed](https://get.opensuse.org/) a try.

## Slowroll Arrivals

Please note that these updates also apply to [Slowroll](https://en.opensuse.org/openSUSE:Slowroll) and arrive between an average of 5 to 10 days after being released in Tumbleweed snapshots. This monthly approach has been consistent for many months, ensuring stability and timely enhancements for users. Updated packages for Slowroll are regularly published in emails on the [openSUSE Factory mailing list](https://lists.opensuse.org/archives/list/factory@lists.opensuse.org/).

## Contributing to openSUSE Tumbleweed

Stay updated with the latest snapshots by subscribing to the openSUSE Factory mailing list.

For those Tumbleweed users who want to contribute or want to engage with detailed technological discussions, subscribe to the [openSUSE Factory mailing list](https://lists.opensuse.org/archives/list/factory@lists.opensuse.org/). The openSUSE team encourages users to continue participating through bug reports, feature suggestions and discussions.

Your contributions and feedback make openSUSE Tumbleweed better with every update. Whether reporting bugs, suggesting features, or participating in community discussions, your involvement is highly valued.

<meta name="openSUSE, Open Source, development, Linux, secure operating systems, open source, Tumbleweed, KDE, Plasma, Frameworks, Qt, Firefox, glibc, LLVM, GStreamer, Git, systemd, OpenSSH, Samba, QEMU, poppler, GraphicsMagick, busybox, cups, xen, ghostscript, expat, Mesa, kernel, CVE, GNOME, sqlite, Ruby, lvm2, openjdk, xfsprogs, rpm, apache2, php8, krb5, rsyslog, clamav, openssl, gnutls, bluez, rsync, python, PostgreSQL, LibreOffice, GIMP, flatpak, emacs, GDM, harfbuzz, cpio, dnsmasq" content="HTML,CSS,XML,JavaScript">
