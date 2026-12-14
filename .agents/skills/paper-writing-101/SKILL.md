---
name: paper-writing-101
description: Draft, revise, and prepare a conference paper from a Git repository or uploaded research materials. Use for venue formatting, literature searches and PDF downloads, scientific figures, independent review loops, or revision from a user-provided Turnitin report.
---

# How to Write a Paper 101

Produce the manuscript source and a submission-ready export in the conference format. Keep working notes and the review checklist outside the manuscript and its submission files.

## Start or resume the to-do list

Use [the checklist template](references/paper-todo.md) as `PAPER-TODO.md` in the manuscript workspace. Open an existing checklist before planning. In a chat without durable files, keep the same checklist in an editable or downloadable artifact and ask for that artifact when resuming in a new chat. Mirror the active tasks into the host's task tool when available.

Record completed work with evidence, the next action, and anything blocked after each stage, review round, or user handoff. Resume at the first dependent open task. Continue independent work while a task is blocked. Keep completed rounds in the checklist and reopen affected tasks when the draft changes.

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

Use [Stop Slop](https://github.com/hardikpandya/stop-slop) as the primary prose pass. Invoke the installed skill or read its published instructions. Cut generic transitions, repetitive sentence patterns, and filler. Preserve disciplinary terms, qualifications, and technical precision.

Use the [figures4papers skill](https://github.com/ChenLiu-1996/figures4papers/tree/main/scientific-figure-making) when creating or revising a paper figure. Use it from the installed skill or its upstream instructions. Use the paper's data, keep plots reproducible, and inspect the exported figures at the venue's print size. Check units, legibility, legends, captions, and figure references.

Keep checkout hashes, branch names, local filenames and paths, build transcripts, rerun bookkeeping, and internal debugging notes in the working checklist. Exclude them from the manuscript, abstract, figures, and poster. Identify evaluated configurations by their scientific behavior, such as fixed-rule firmware or a configurable bytecode interpreter with a loaded station program. When the venue requires an exact software identifier, put it in a software citation, artifact statement, or supplement as appropriate. Preserve reproducibility details that affect interpretation, including simulator and runtime choices, model assumptions, and scenario settings. Before delivery, inspect the rendered exports for internal identifiers and workflow language.

## Review, fix, and repeat

1. Freeze a reviewable snapshot and add a numbered round to the checklist. Launch a fresh independent reviewer subagent with the current draft or rendered paper, venue requirements, and enough evidence to check the claims. Ask it to review without editing and list each finding's location, impact, and proposed correction. Ask it to flag blockers for correctness, novelty claims, methods, citations, figures, anonymity, or venue compliance. If the host lacks subagents, use a separate fresh chat with the same inputs and import its findings. Keep the independent review open while waiting.
2. Verify the findings against sources, evidence, and venue rules. Add accepted fixes to that round, revise, and verify each fix. Record why disputed findings were dismissed. Rebuild and check the affected sections and related figures, citations, and claims.
3. After edits or unresolved blockers, open a new round with a fresh reviewer and the new snapshot. Continue while fixes make progress. Pause if the same blocker recurs without progress, required evidence or judgment is missing, or the reviewer is unavailable. Record the reason and the next action. Close review when a fresh reviewer finds no submission blockers, all accepted fixes are verified, and the draft passes the venue and manuscript checks.

## Use the author's Turnitin PDF and finish

Follow [the report and passage-editing procedure](references/turnitin.md) after the review loop. Use the Turnitin-checked PDF supplied by the author. Keep the report tasks pending if the PDF is missing and give the author the reviewed draft plus the handoff.

After report edits, rerender and recheck the changed passages in context. Reopen the independent review if claims, evidence, attribution, or interpretation changed. Before delivery, confirm the current export matches the source, meets the venue's format and page limit, resolves references, contains no internal workflow material, and passes the checklist for the current version. Deliver the manuscript source, required figures, and final export. Report any unfinished item with its exact blocker.
