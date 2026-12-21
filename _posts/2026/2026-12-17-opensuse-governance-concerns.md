---
author: 'Hans de Raad'
date: 2026-12-17 18:00:00+00:00
layout: post
image: /wp-content/uploads/2026/07/os.png
license: CC-BY-SA-3.0
title: 'openSUSE governance: who decides, and who delivers?'
badge: Community Contribution
categories:
- Announcements
- openSUSE
- Project
- Community
- Governance
tags:
- openSUSE
- Project
- Community
- Governance
- Board
- Election
- members
---
# openSUSE governance: who decides, and who delivers?

**TL;DR**

- A clearer path to decisions is worth having. Decisions also need people to deliver them, safeguards for those they affect, and a way to learn whether the change helped.
- Nothing describes how a project roadmap connects to SUSE's people and plans. I ask for a named, authorized counterpart.
- Two questions for the Board before voting closes on Monday 21 December: does the 40 percent affiliation limit apply to the new committees, and how does the chair's veto apply to the Board's new powers?

A reasoned “no” helps a contributor improve an idea or move on. Silence leaves them waiting.

On 14 December I [raised questions on the project list](https://lists.opensuse.org/archives/list/project@lists.opensuse.org/message/RWQOKJN5PJO3FWOWTXCOZRSQSWC6I5UK/) about the proposed governance structure, and above all about the relationship between openSUSE, SUSE and independent contributors. The [article that set out the case for the proposal](https://news.opensuse.org/2026/12/15/evolving-opensuse-governance/) on this site a day later makes a compelling argument for a clearer path from an idea to a decision, even when consensus cannot be reached. That is a problem worth solving. My remaining question is how the new structure would turn decisions into results while preserving the autonomy of the people who do the work.

The [proposal before the members](https://github.com/openSUSE/opensuse-project-documents/blob/62a24658fcbc0e5ae6eaea84a3e2af622834932d/proposals/2026/governance.md) adds a Technical Steering Committee (TSC) and a Community & Marketing Committee (CMC) next to the Board, first appointed by the Board and then elected. The TSC sets project-level technical direction and settles disputes when consensus fails. The Board keeps its role and gains powers of oversight and appeal. I look at four things here: deciding, delivering, safeguarding and learning. The relationship with SUSE runs through all of them.

## Deciding is not delivering

It was [described on the list](https://lists.opensuse.org/archives/list/project@lists.opensuse.org/message/XCW5QSGHX3WSPHQFHCBZ7HE3ZZ4ZKXL7/) how the discussion about enabling frame pointers went stale and the proposal died without a decision. A TSC would give such a proposal a path to one.

A second case shows a different constraint. On 29 November it was [announced](https://lists.opensuse.org/archives/list/project@lists.opensuse.org/message/6CMY6ATVT7FD4YSZZXY5PDNPUGNMN7Z3/) that code.opensuse.org would be shut down on 7 December for lack of maintainers. The service is offline now, and the notice in its place asks anyone willing to maintain it to get in touch. The immediate difficulty there was capacity, not a missing decision. Both problems matter, and solving one does not solve the other.

The proposal recognizes the difference. TSC decisions compel nobody to work. Infrastructure operators are consulted before a decision that affects them, their answer is published, and they may decline or defer with public reasons. That is the best mechanism in the text, and it covers infrastructure only. I propose the same targeted step for the maintainers and release managers who would have to carry a decision: ask them first, record who is willing to do the work, and publish the constraints. That gives nobody a blanket veto. It makes the cost of a decision visible before it is taken.

The path to a decision also needs a clock. No clause says when a request to the TSC gets its first answer. [Drupal core](https://project.pages.drupalcode.org/governance/core/drupal-core/) expects feedback within a week on changes tagged for a particular sign-off, and escalates when it does not come. For openSUSE, an acknowledgment, a named contact and a next step would be a good start.

TYPO3 shows how the pieces fit. In its [first funding round of 2026](https://news.typo3.com/article/members-have-selected-four-ideas-to-be-funded-in-round-one-2026), only one of three team ideas found a willing implementer. That idea, ranked second, was funded and [delivered](https://news.typo3.com/article/team-budget-report-update-the-educational-sitepackage-extension-and-tutorial). The top-ranked idea, an overhaul of the Extbase documentation, came back with a named contributor, was [funded in the second round](https://news.typo3.com/article/members-have-selected-four-ideas-to-be-funded-in-round-two-2026) and was [reported complete](https://news.typo3.com/article/extbase-documentation-overhaul-complete) in July. The vote made the priority visible. Connecting it to a person made delivery possible.

Where a maintainer resists a project-wide decision, a real blockage, a sound technical objection and a simple lack of time can look alike. The text stages its escalation and keeps changes to maintainership for the last resort. Those safeguards will have to prove themselves in practice, because new authority over contributors is justified only as far as it makes contributing easier.

## Where does SUSE fit?

The discussion has been clear that SUSE employees are the largest group of contributors and that SUSE builds on openSUSE's work, with commercial requirements that a TSC decision could cut across. It has also been clarified that the proposal does not oblige SUSE to follow openSUSE's technical decisions in its products, and argued that a shared roadmap would let openSUSE deal with SUSE and other organizations as a project. I agree with all of that.

The ballot text keeps the Board as the point of contact with SUSE, provides for coordination on infrastructure and asks committee members to disclose an employer's interest. What I cannot find is a mechanism that connects the TSC's roadmap to an organization's engineering commitments and product dependencies. Under the proposal the roadmap is made in the TSC, while the relationship with SUSE sits with the Board, which does not set detailed technical direction.

Leap shows why this matters. Leap 16.1 [keeps source and binary identity](https://news.opensuse.org/2026/11/03/leap-unites-traditional-and-immutable/) with SUSE Linux Enterprise Server. A change to that shared base which preserves the identity needs coordination with SUSE. Diverging is possible and has its own cost. A committee member who works for SUSE cannot commit SUSE's engineering resources, and should not be expected to. Coordinating between organizations and voting on a committee are different responsibilities.

I therefore ask the Board and SUSE for a named, authorized counterpart for project-level roadmaps: someone who can coordinate inside SUSE, seek commitments and explain constraints, working with the Board's existing liaison role and in public wherever practicable. This is not a request for a seat, a vote or a veto. Fedora, which was named among the models for the TSC, has such a function. Its [Operations Architect](https://communityblog.fedoraproject.org/job-posting-fedora-operations-architect/), employed by Red Hat, works with the Fedora Council, the elected steering committee and RHEL engineers and product managers.

The same should hold for other organizations. openSUSE already [welcomes sponsorship](https://news.opensuse.org/2026/07/20/case-for-sponsoring-os/) in money, hardware and services. A public roadmap could make it easy to offer resources for a specific item, without buying votes or outcomes.

## Two questions for the Board before Monday

**Committee composition.** The [Board election rules](https://en.opensuse.org/index.php?title=openSUSE:Board_election_rules&oldid=209691) limit the share of elected Board seats that people affiliated with one organization may hold to 40 percent, and they place that limit among the eligibility rules. In February the question [was raised](https://lists.opensuse.org/archives/list/project@lists.opensuse.org/message/ZB7IO5EL7OYK5NXBKEGX4HOVE4W3ADFE/) whether the committees should get an equivalent. The [answer at the time](https://lists.opensuse.org/archives/list/project@lists.opensuse.org/message/3J33KR7EZF22KEU2EQVEVWSGQD6HWPVN/) was that this was a point to discuss and that no further limit had been prescribed.

The text on the ballot now says that committee members are elected under "the same electorate and eligibility rules" as the Board. Applied to each five-seat committee, the limit would allow no organization more than two affiliated members. Yet it has also been stated, in the same article that confirms that the existing eligibility rules apply, that nothing in the proposal prevents members from electing "a TSC composed entirely of SUSE employees". I may be reading the text differently from the way it was meant, and members should not each have to resolve that before they vote.

*Does the 40 percent limit apply separately to the TSC and the CMC, including interim appointments, vacancies and changes of affiliation during a term? If not, how is that reconciled with the text on the ballot?*

**Oversight.** The [Guiding Principles](https://en.opensuse.org/openSUSE:Guiding_principles#Governance) give the SUSE-appointed chair a veto over Board decisions. It was [clarified on the list](https://lists.opensuse.org/archives/list/project@lists.opensuse.org/message/UKO6ZOANNS6DL7JXCV4FTW7YL4RI3MT5/) on 13 December that this is a veto and nothing more, and that it has, as far as is known, never been used. The proposal gives the Board new decisions to take on appeals and on the size, membership and dissolution of committees, and some of them need a two-thirds majority.

*How does the chair's veto apply to these new decisions, and where two thirds of the voting Board members are required, does the chair count toward that majority?*

An answer from the Board before voting closes on [Monday 21 December, 23:59 UTC](https://news.opensuse.org/2026/12/07/governance-referendum-2026) would help every member who has not voted yet. It can explain the text on the ballot. It cannot change it.

## Making authority accountable

If the proposal passes, the Board appoints the first members of both committees, and they hold the full mandate for up to six months before elections. The text gives no procedure for choosing them. I ask for a public call, published criteria and a realistic plan for the work that ten committee seats bring.

Appeals deserve a second look. The Board reviews whether the TSC followed its procedures and stayed within its mandate, and leaves the technical merits alone. That division is sound. But a decision stays in force during an appeal unless the Board suspends it, the text does not say who may appeal, and there is no further instance when the dispute is about the Board's own reading of a mandate. The appeal provision is also not named among the clauses that only a member ballot can change, although changes that alter a protected provision indirectly still need one. A published explanation of how that applies to appeals would help, and durable protection would take a member-approved amendment.

The aim in all of this is accountable authority that does not become one more layer between contributors and their work.

## How will we know whether it helped?

A yardstick has already been proposed in the discussion: judge governance by its effect on the combined time and effort of contributors. I would hold the new structure to that. In my own work a change is not closed until someone has checked that it did what it was meant to do.

The [maintainers' survey of 2021](https://en.opensuse.org/Maintainers-surveys_2021) gives a starting point: 71 percent of the 85 people who answered said their projects and packages needed more contributors. Asking comparable questions now, and including newcomers, would set a baseline. I would also track how long people wait for a first answer, how many cross-project decisions are carried out, and how much coordination work the new arrangements add. Faster decisions are no progress if they cost participation. A public review after a year of elected committees would show what works and what needs changing.

Most of this needs no new committee. A response practice, consultation before decisions, a counterpart at SUSE and a baseline can be pursued whichever way the vote goes.

I am not arguing for the status quo, and I am not yet convinced that the proposed structure, taken as a whole, gets the balance right. I am open to evidence that changes my view. Whatever members decide, the changes we make should make it easier for people to take part, to contribute and to take responsibility for the work they care about. That is what I hope we can achieve together.
