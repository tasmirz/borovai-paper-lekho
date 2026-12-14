---
name: paper-writing-101
description: Draft, revise, and prepare a conference paper from a Git repository or uploaded research materials. Use for venue formatting, literature searches and PDF downloads, scientific figures, independent review loops, or revision from a user-provided Turnitin report.
---

# How to Write a Paper 101

Produce the manuscript source and a submission-ready export in the conference format. Keep working notes and the review checklist outside the manuscript and its submission files.

## Start or resume the to-do list

Use [the checklist template](references/paper-todo.md) as `PAPER-TODO.md` in the manuscript workspace. Open an existing checklist before planning. In a chat without durable files, keep the same checklist in an editable or downloadable artifact and ask for that artifact when resuming in a new chat. Mirror the active tasks into the host's task tool when available.

Record completed work with evidence, the next action, and anything blocked after each stage, review round, or user handoff. Resume at the first dependent open task. Continue independent work while a task is blocked. Keep completed rounds in the checklist and reopen affected tasks when the draft changes.

## Load the companion skills first

Before drafting, editing, or designing figures, locate and read [Stop Slop](https://github.com/hardikpandya/stop-slop) and [figures4papers](https://github.com/ChenLiu-1996/figures4papers/tree/main/scientific-figure-making). Figures4papers may be listed as `scientific-figure-making`. Verify that both skill files open. If either is missing and installation is authorized, use the host's skill installer with the linked upstream source, then verify and read the installed skill. If installation is unavailable, read the upstream instructions and record the fallback in the checklist.

Record where each skill was loaded from and what it changed in the paper or poster. For each pass, distinguish loading the guidance, applying it, and verifying the output. Record the reason for any pass that does not apply.

## Prepare the repository and agree on the paper

1. Open the paper's GitHub checkout in the current editor or agent, including Claude Code if using that host. Check the current branch, upstream, and working tree. On a clean tracked branch, fetch and run `git pull --ff-only` before editing. Preserve local changes. If the branch is dirty, diverged, or lacks an upstream, record what prevented the update and resolve the repo state with the author if it affects the draft. In chat, work from the supplied files or repository snapshot and record its version if known.
2. Read the author's venue template and instructions. If only the venue is known, look up its official template and call for papers. Record the target track, page limit, review anonymity, bibliography style, figure specifications, and any AI-use disclosures that apply. Ask for the template or rules when they remain ambiguous.
3. Use `grill-me` for the author's intent, or `grilling` if that is the installed name. If neither is installed, interview the author directly. Read existing project material first, then ask focused questions about the research question, contribution, baseline, data, evidence, and limitations. Recommend answers where helpful and settle the scope and claims with the author before drafting.

## Research before drafting

Find the closest prior papers using scholarly search, venue proceedings, or publisher pages. Read relevant sections and check what each paper supports. Download available author, repository, or publisher PDFs through legitimate access and verify that each file opens and matches the title. When you cannot retrieve a full text, record its canonical link and access status. Cite only claims supported by material you could inspect. Keep PDFs and reports out of the submission and any public repo unless their inclusion is authorized.

Record each cited source's verified bibliographic metadata and the claims it supports. Identify what differs from the closest prior work and what your evidence can establish. Ask for missing evidence when it blocks a defensible contribution. Use the project data and available results. Leave missing results as open checklist items and keep them out of the paper's claims.

## Draft, edit, and make figures

Draft in the venue template from the agreed intent, evidence, and literature. Model claims on the experimental design, uncertainty, and limitations. Compile or render in the project format and check that citations and cross-references resolve.

For a systems paper, explain the system before reporting its scores. Read the implementation and experimental fixtures as well as the thesis. Identify the components and interfaces, trace a representative input through the software and hardware to an observable output, and describe any application language, compiler, or execution format that is part of the contribution. Describe the simulation or experimental environment in terms of its models, execution backends, synchronization, stimuli, and measurements. Add an architecture figure when it helps readers follow the data and control flow. State which configuration each set of results actually exercised.

- For a compiler or configuration language, show a short source example and its generated representation. Trace an input through the transformation and execution. Check the example using the implementation, and label any schematic or incomplete excerpt.
- For formal verification before deployment, identify what the solver analyzes, the assumptions and properties, and how to interpret a proof or counterexample. Describe the executed test coverage separately. Explain which checks the export or deployment gate requires and distinguish gate behavior, successful deployment, and field validation in the reported evidence.
- For a simulator or hardware contribution, choose project screenshots, layout views, or CAD renders that illustrate specific methods or design decisions. Explain the relevant interface, electrical, or mechanical rationale. Label renders and simulation images in their captions. Base fabrication and bench-test claims on the corresponding evidence.

Apply Stop Slop to the paper and any poster prose before review. Cut generic transitions, repetitive sentence patterns, and filler. Preserve disciplinary terms, qualifications, and technical precision. Check any substantive edits against the evidence and record representative passages or decisions in the working checklist.

For a new or revised scientific plot, follow the relevant figures4papers reference or example before choosing the layout, type scale, or export settings. Apply this pass to plots in both the paper and poster. Use the paper's data, keep the plotting source reproducible, and inspect the plotted units, legends, and typography in the rendered artifact at print size. For screenshots, CAD renders, and system diagrams, document the source or generation method and use the appropriate workflow. Check their legibility, captions, and references in context. After a change to a figure or its placement, inspect the revised export again.

Keep checkout hashes, branch names, local filenames and paths, build transcripts, rerun bookkeeping, and internal debugging notes in the working checklist. Exclude them from the manuscript, abstract, figures, and poster. Identify evaluated configurations by their scientific behavior, such as fixed-rule firmware or a configurable bytecode interpreter with a loaded station program. When the venue requires an exact software identifier, put it in a software citation, artifact statement, or supplement as appropriate. Preserve reproducibility details that affect interpretation, including simulator and runtime choices, model assumptions, and scenario settings. Before delivery, inspect the rendered exports for internal identifiers and workflow language.

## Review, fix, and repeat

1. Freeze the source and its rendered export. In the numbered checklist entry, record their version or digests, the review scope, and the reviewer. Give a fresh independent reviewer the rendered paper, any poster included in the review, the venue rules, the author's latest comments, and evidence for the claims. If subagents are unavailable, use a fresh chat and import its findings. Keep the round open until the independent review returns.
2. Ask the reviewer to read the rendered submission from the audience's point of view before checking the source material. Ask whether a reader can follow the contribution, methods, architecture or data flow, and results from the paper and its figures. Then check the claims against the evidence, the references, the venue rules, and the author's comments. Ask for each finding's page or section, impact, and proposed correction, plus an explicit blocker verdict.
3. Record each finding as accepted or dismissed, with the reason and the evidence for each fix. Rebuild and inspect the affected passages, figures, and references. Open a fresh independent round after changes to claims, evidence, methods, attribution, interpretation, or anything that affects how the reader understands the work. Record purely typographic or layout-only changes and check the new export locally. If review stalls or requires unavailable evidence, record what remains open and why.
4. Close the review only after recording the latest independent verdict, the outcome of every accepted finding, and the exact version being delivered. If the delivered version differs from the reviewed version, record the differences and the verification for each. State the number of completed independent rounds and any pending checks in the handoff. Describe each artifact according to its review scope, including whether only the manuscript received independent review.

## Use the author's Turnitin PDF and finish

Follow [the report and passage-editing procedure](references/turnitin.md) after the review loop. Use the Turnitin-checked PDF supplied by the author. Keep the report tasks pending if the PDF is missing and give the author the reviewed draft plus the handoff.

After report edits, rerender and recheck the changed passages in context. Reopen the independent review if claims, evidence, attribution, or interpretation changed. Before delivery, confirm the current export matches the source, meets the venue's format and page limit, resolves references, contains no internal workflow material, and passes the checklist for the current version. Deliver the manuscript source, required figures, and final export. Report any unfinished item with its exact blocker.
