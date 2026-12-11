---
author: openSUSE Indonesia Community
date: 2026-12-10 10:00:00+07:00
layout: post
image: /wp-content/uploads/2026/12/hack-week-26.png
license: CC-BY-SA-3.0
title: Bringing Hack Week 26 to Indonesian Campuses and Testing Desktop Accessibility
badge: Community Contribution
categories:
- Community
tags:
- hackweek
- indonesia
- accessibility
- gnome
- tumbleweed
---

During openSUSE Hack Week 26 (November 30 to December 4), our "Hack to the Future" week in Indonesia focused on two goals: welcoming a new generation of students into open source and making sure our desktop works for everyone.

Across four institutions, span from Politeknik Artificial Intelligence Budi Mulia Dua (PLAI BMD), UIN Sunan Kalijaga Yogyakarta, Politeknik Negeri Cilacap (PNC) to Universitas Teknologi Digital Indonesia (UTDI), a total of 141 students and lecturers joined our sessions to explore openSUSE and jump into their own Hack Week projects.


## Campus Outreach & Tech Talks Across Four Institutions

As part of the Hack Week 26 project [openSUSE Campus Outreach & Tech Talks in Indonesia](https://hackweek.opensuse.org/26/projects/opensuse-campus-outreach-and-tech-talks-in-indonesia), we ran hands-on workshops, live demos, and discussions on how anyone can start contributing to open source, whether through code, localization, documentation, or community building.

Turnout across the four campuses showed how eager students are to learn when we meet them where they are:

* **Politeknik Artificial Intelligence Budi Mulia Dua (PLAI BMD):** 15 participants (attending throughout the five-day event) 
* **UIN Sunan Kalijaga Yogyakarta:** 15 participants
* **Politeknik Negeri Cilacap (PNC):** 30 participants
* **Universitas Teknologi Digital Indonesia (UTDI):** 81 participants

At PLAI BMD, the lecturer Mabrur Roh Bintang Jaya about starting a campus Linux Study Club grew into a five-day series covering open-source contributions, Weblate localization, containerization, and Kubernetes. Over at UTDI and UIN Sunan Kalijaga, students explored openSUSE Leap 16.1, tested workflows, and earned their first openSUSE Kudos badges.

<p>The sessions featured:
* <em>How to Start Contributing to Open Source and Join Hack Week</em> by Siska Iskandar (Marketing at openSUSE and GEDSI at BlankOn)
* <em>Hands-On Project Translation in Weblate</em> by Sendy Aditya Suryana (Senior Software Engineer, openSUSE Project Member and BlankOn Linux contributor)
* <em>Introduction to Containerization</em> by Aayaan Mateen (Community Lead at FOSSLA &amp; DevOps Consultant at Digital Aultis)
* <em>Adopting the right Linux distros</em> by James 'Jim' Ed Randson (Release engineer team member at openSUSE and maintainer of KDE Plasma variant on BlankOn Linux)
* <em>Beyond Coding: Understanding the Open Source Ecosystem</em> by Mabrur Roh Bintang Jaya (Lecturer at Politeknik Artificial Intelligence (AI) Budi Mulia Dua)
* <em>From 2 Hours to 2 Minutes, A real-world ETL acceleration story</em> by Yurio Windiatmoko S.Si, M.Kom. (Lecturer at Politeknik Artificial Intelligence (AI) Budi Mulia Dua)
* <em>Dari Kontainer ke Kubernetes</em> by Heri Muhrial, S.Kom., M.Kom (Lecturer at Politeknik Artificial Intelligence (AI) Budi Mulia Dua)
* <em>My Journey as an Open Source Developer and how to contribute in the agentic era of Open Source</em> by Swastik Baranwal (TODO Group Ambassador).
</p>

## What Participants Built and Shared

One of the best aspects of Hack Week is seeing newcomers take an idea and run with it. Several participants documented their experiments, localizations, and experiences on campus throughout the week:

* **AI-Readiness Evaluation for `docbuild`:** Imam Wahyudi (`ImamWahyudiz`) from Kelompok Studi Linux (KSL) UIN Sunan Kalijaga built `docbuild-llms-eval`, an automated evaluator and MCP server to audit Markdown and `llms.txt` outputs generated from SUSE/openSUSE documentation pipelines, uncovering duplicate index entries that led to two upstream issues (`#856` and `#857`). Read his write-up: [My AI Agent Scored 100%. The Docs Still Got an F.](https://dev.to/imamwahyudiz/my-ai-agent-scored-100-the-docs-still-got-an-f-28o0)
* **Sundanese Localization on Weblate:** Sendy Aditya Suryana documented his work on localising openSUSE interfaces for native Sundanese speakers: [openSUSE Hack Week Report: Sundanese Translation](https://sendyyeah.com/blog/2026/12/04/opensuse-hackweek-report-sundanese-translation)
* **Reflections on Code and Mother Tongue:** Ridhwan Hadayana shared a thoughtful reflection on the importance of local languages in software during Hack Week: [Di Antara Baris Kode dan Bahasa Ibu](https://medium.com/@ridhwanhadayana/di-antara-baris-kode-dan-bahasa-ibu-339049931d9f)
* **First Steps in Open Source & AI:** Archie Putra wrote about discovering open-source workflows and experimenting with AI tools during the event: [Mengenal Dunia Open Source dan Bereksperimen dengan AI: Pengalaman Mengikuti openSUSE Hack Week 26](https://medium.com/@archieputra239/mengenal-dunia-open-source-dan-bereksperimen-dengan-ai-pengalaman-mengikuti-opensuse-hack-week-26-42f1ea2b418e?postPublishedType=initial)
* **Campus Organizer Recap:** Mabrur Roh Bintang Jaya shared how the five-day program came together at PLAI BMD: [Bringing openSUSE Hack Week 26 to Our Campus](https://medium.com/@rohbintang/bringing-opensuse-hack-week-26-to-our-campus-e6e8bbea97a3)
* **Event Highlights Reel:** Catch a quick look at the energy from our campus sessions on [Instagram](https://www.instagram.com/reel/DguLQfUhtQN/?gwpx=MTFlODN5MnlnYjJpYQ%3D%3D).

## Cross-Disability Accessibility Audit on Tumbleweed (GNOME 51)

Alongside the campus talks, we completed our [Cross-Disability Accessibility Audit (Deaf & Blind) on openSUSE Tumbleweed (GNOME 51)](https://hackweek.opensuse.org/26/projects/cross-disability-accessibility-audit-deaf-and-blind-on-opensuse-tumbleweed-gnome-51) in collaboration with Pusat Layanan Difabel (PLD) at UIN Sunan Kalijaga Yogyakarta.

Working directly with two deaf participants and one blind participant using tailored informed consent and hands-on desktop tasks, we evaluated real-world usability based on their experiences:

* **For deaf users:** We tested how easily users could identify visual alerts under Wayland, notice silent system notifications, check webcam frame-rate clarity in GNOME Snapshot for Indonesian Sign Language (BISINDO), and read Indonesian translations in Settings and package tools.
* **For blind users:** We evaluated Orca screen reader activation (`Alt + Super + S`) under Wayland, keyboard-only traversal across GNOME Shell and Files, accessible labels in package management tools, and the clarity of Indonesian Text-to-Speech (TTS).

The completed baseline findings, categorized into Passes, Friction points, and Blockers, provide concrete, actionable feedback to improve accessibility in upstream GNOME and openSUSE, as well as Indonesian localization.

## Looking Ahead

Showing up in classrooms, labs, and community spaces turns simple introductions into lasting contributors. Seeing 141 students and lecturers engage with openSUSE and watching first-time participants publish upstream bug reports, translations, and blog posts within a single week reminds us why grassroots outreach matters.

Thank you to all the campus hosts, student clubs, the PLD (Disability Service Center) at UIN Sunan Kalijaga, speakers, and everyone who hacked, tested, and shared their stories with us during Hack Week 26!
