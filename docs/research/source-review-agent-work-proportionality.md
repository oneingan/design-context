# Source Review: Proportionate Agent Work and Verification

## Summary

- Preserve acceptance guarantees while calibrating the scope and cadence of agent work and verification.
- Articles and vendor documentation provide calibration evidence, not new design foundations; standalone social posts are excluded.
- The main gap is the unconditional separate verification pass in agent-operability guidance, not a lack of testing or simplicity principles.
- Prefer small changes to the existing playbook, orchestration patterns, and checklist; do not add a new canonical layer or model-specific defaults.
- A bounded before/after pilot tests validation decisions, not production coding speed or long-run reliability.

## Status and trigger

Source-only review, opened 2026-10-19 against `dfb8fd9afdfc09b5e97a93b9d9f03586dc0092bb`. The user authorized source review followed by bounded integration and evaluation. Recurring reports of excessive checks, tool indirection, and expanding work prompted this review; those reports are a trigger, not measured evidence. No private conversations or participant identities are imported.

Apply `docs/research/source-ingestion-workflow.md` within `docs/research/source-review-workflow.md`. ADRs 0006 and 0007 retain the boundary: agent enablement serves domain design. Capabilities protected here are invariant validation, boundary and contract review, independently testable workflows, and maintainable evolution.

## Sources and locators

All sources were read on 2026-10-19. Vendor documentation is mutable and has no publication date established by this review; its consultation date is not a release date.

| Id | Author / source / publication | Locator and evidence type | Scope and limits |
|---|---|---|---|
| `awp-s1` | Anthropic, [Prompting Claude Opus 5](https://docs.anthropic.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5) | Task scope and over-verification; Self-correction; Controlling subagent spawning. Vendor guidance. | Reports that additional verification instructions can duplicate model behavior. Specific to Opus 5; claimed quality preservation is not independently established here. |
| `awp-s2` | Anthropic, [Prompting Claude Opus 5.5](https://docs.anthropic.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-5) | Calibrate effort; Prompts written for thinking disabled. Vendor guidance. | Effort labels are not equivalent across versions; unchanged settings may lengthen turns. Do not turn settings into universal policy or infer that lower effort necessarily hallucinates. |
| `awp-s3` | Anthropic, [Prompting best practices](https://docs.anthropic.com/en/docs/build-with-claude/prompt-engineering/claude-prompting-best-practices) | Overthinking and excessive thoroughness; Workflows across multiple context windows; Overeagerness. Vendor guidance. | Some advice names Opus 4.6; visual verification tools can be useful. Neither unconditional tool invocation nor banning browser checks follows. |
| `awp-s4` | Naresh Jain, [Are Harnesses Worth the Cost?](https://martinfowler.com/articles/are-harnesses-worth-the-cost.html), 2026-10-13 | Experiment setup; Economics; Boundaries; Practical implications. Small comparative experiment. | One greenfield Java service, unusually detailed brief, ten runs per condition/model at low reasoning. Guides and sensors changed together; their contributions cannot be isolated. Published on Fowler's site, not authored by Fowler. |
| `awp-s5` | Armin Ronacher, [Astra for Coding: Why Are We Doing This Again?](https://lucumr.pocoo.org/2026/9/7/astra-why/), 2026-09-07 | Codegolf Tool Calls; Python to run Node.js to run PowerShell; 35 Hours on a Single Prompt. Practitioner report with examples. | Includes a deliberately autonomous experiment and observations in ordinary coding. Supports investigating indirect work and weak stopping behavior, not a ban on Python or a model ranking. |
| `awp-s6` | Birgitta Böckeler, [The role of developer skills in agentic coding](https://martinfowler.com/articles/exploring-gen-ai/13-role-of-developer-skills.html), 2025-03-25 | Too much up-front work; Verbose and redundant tests; Overly complex or verbose code. Practitioner report. | Describes recurring steering needs, not a longitudinal regression study. More tests or code are not automatically more value; fewer are not automatically better either. |
| `awp-s7` | Earendil, [Measuring the Sloppiness of Code](https://earendil.com/posts/measuring-code-sloppiness/), 2026-09-10 | Correctness versus structural quality; LOC, verbosity and erosion; SlopCodeBench discussion. Research commentary with exploratory measurements. | Benchmark conclusions are reported through this article; this review does not reproduce or independently validate the underlying study. Metrics can be gamed and do not replace design judgment. |
| `awp-s8` | Peter Steinberger, [Shipping at Inference-Speed](https://steipete.me/posts/2025/shipping-at-inference-speed), 2025-12-28 | codex vs Opus; My Workflow; Tooling & Infrastructure. Practitioner report. | Slower individual turns can reduce subsequent repair. Personal workflow, dated model comparisons, and effort preferences are not portable defaults. |

Anthropic sources are tool-specific edge evidence. The other sources calibrate existing design and agent-operability guidance. Ronacher and Earendil share an organizational context; practitioner convergence is not a count of independent experiments. Jain develops Specmatic, used in his experiment. None of these sources proves that all newer agents are slower or that a particular checking cadence is universally optimal.

### Quantitative evidence that changes the interpretation

In `awp-s4`, Sol averaged 6m51s without the added behavioral harness and 19m53s with it; both conditions passed all 178 external acceptance checks in 10/10 runs. Luna improved from 3/10 to 10/10 accepted runs with the harness. Both conditions retained external evaluation. The proposed final-gate-only workflow was not itself measured. These results justify comparing feedback cadence, not deleting independent acceptance checks or promising a threefold speedup.

## Claims and context fitness

| Id | Portable claim / design consequence | Current home | Classification / response |
|---|---|---|---|
| `awp-01` | Feedback during construction and evidence for acceptance have different purposes; cadence should follow the uncertainty and consequence being checked. (`s1`, `s3`, `s4`) | Playbook 03 §10 already selects evidence by claim; playbook 11 §7 and checklist 06 require a separate pass unconditionally. | Partial gap / possible model over-application. Qualify the mechanism while preserving acceptance and required gates. |
| `awp-02` | Repeating a check needs an invalidated result, changed obligation, or uncovered uncertainty; an unchanged valid result need not be regenerated just to form a packet. (`s1`, `s4`, `s6`) | Pattern 04 proof packet; playbook 11 validation/evidence steps. | Partial gap. Make validity and traceability explicit; evidence about a different revision, input, or environment is not reusable. This is the framework's synthesis, not a measured universal reuse rule. |
| `awp-03` | Completion and lack of progress need observable criteria, rather than continued activity or exhausted resources. (`s5`, `s8`) | Pattern 04 recovery loop and independently testable slice; work contracts. | Partial gap. Strengthen existing stopping and escalation guidance without fixed time or turn limits. |
| `awp-04` | Tool choice and extra artifacts should serve a concrete claim or outcome; indirect scripts and browser checks can each be justified. (`s3`, `s5`) | Runner Adapter; playbook 11 edge adapters; evidence by claim. | Covered. Link existing guidance; do not add a tool blacklist, browser rule, or new orchestration layer. |
| `awp-05` | Correctness does not settle structural quality; redundant tests, speculative abstractions, and larger diffs can add maintenance cost. (`s6`, `s7`) | Principle 06 deletion test, interface-as-test-surface and speculative seams; architecture checklist. | Covered. Preserve these design criteria instead of imposing LOC targets or deleting tests based on coverage alone. |
| `awp-06` | Efficiency should include acceptance, review burden and rework, not only latency, tokens or throughput. (`s4`, `s8`) | Checklist 06 adoption metrics. | Partial gap. Add time to an accepted result to the existing metric, not a new metrics framework. |
| `awp-07` | Recalibrate model effort and inherited prompts when runtime behavior changes. (`s1`, `s2`, `s3`, `s8`) | Source review workflow already accepts model compatibility evidence. | Edge-specific / needs benchmark. Retain here; no model names, effort values, or automatic lowering policy in core. |

## Proposed canonical response — recorded before editing

| Proposal | Target | Change and rationale | Risk / review |
|---|---|---|---|
| `awp-prop-01` | `context/playbooks/11-agent-ready-repository-playbook.md`, step 7 | Define targeted feedback, conditional widening, and acceptance evidence. Replace unconditional additional verification with review of uncovered standards or semantic risks. Link evidence selection to playbook 03 §10. | Must not imply self-reported success, permission to skip required gates, or an agent-owned relaxation of acceptance criteria. |
| `awp-prop-02` | `context/patterns/04-agent-work-orchestration-patterns.md`, patterns 5/6/8 | Reuse valid traceable evidence; bound continuation by outcome and progress; stop a completed slice before speculative expansion. | Keep risks visible: stale evidence, premature completion, and unfinished work at a budget boundary. |
| `awp-prop-03` | `context/review/06-agent-operability-checklist.md` | Evaluate the playbook's policy instead of requiring another pass; check outcome-based stopping, evidence validity, and end-to-end effort. | Checklist must evaluate rather than repeat the entire procedure. |
| `awp-prop-04` | Nearest maps and area manifests | Expose validation calibration, completion, and evidence proportionality in existing summaries/load hints. | No new canonical paths or recursive reading lists. |

Vocabulary: use existing work contract, acceptance criteria, evidence, sensor, invariant, boundary and handoff language. No new glossary term is needed. Preserve historical `src-prop-020`; record a subsequent qualification rather than rewriting the original decision.

ADR: no new ADR proposed. This changes a verification mechanism within the existing risk- and claim-shaped evidence policy, not acceptance authority, mandatory gates, vendoring, or design ontology. Changing those guarantees later would require separate policy review.

## Explicit non-imports

- No standalone tweets, social-post excerpts, private chat text, or raw article copies.
- No blanket exemption from tests, independent acceptance evidence, human semantic judgment, security checks, CI or release obligations.
- No universal ban on Python, headless browsers, subagents, or full suites.
- No requirement to write a validation plan or produce a new artifact for every small edit.
- No model ranking, effort preset, fixed budget, token target, or LOC-reduction quota.
- No extra principle document, new top-level area, prompt pack, or benchmark platform.

## Validation and disposition

Before/after scenarios and results belong in `docs/research/agent-work-proportionality-evaluation.md`. The limited pilot tests proposed validation decisions with controlled context; it cannot establish actual runtime savings, fewer executed checks, production correctness, or human rework reduction. Those require a consumer implementation trial.

First-pass integration completed on 2026-10-19: `awp-prop-01` through `awp-prop-04` applied in the three existing canonical leaf documents and their nearest maps/manifests. The leaf changes add six net lines, no checklist items, no new canonical files, and no requirement to create an artifact for every edit. The project manifest, glossary, foundational principles, ADRs and vendoring boundary are unchanged. Subsequent proposals `src-prop-030` through `src-prop-032` record the qualification of historical `src-prop-020` without rewriting it.

The pilot completed eight scheduled runs. Both variants met the frozen acceptance/evidence/scope/recovery criteria; no acceptance regression was observed. Extra baseline reviews are not automatically classified as waste. A global append-system Nix policy was discovered after execution, so clean-context isolation was not fully achieved; retain the disclosed observations, not a claim of causal or productivity improvement. No reruns or post-output canonical tuning were performed.

Accepted as calibration: claim-shaped cadence, valid-evidence reuse, completion/progress bounds, and time-to-acceptance wording. Covered without extra canonical text: tool choice, deep modules, speculative seams and structural-quality review. Deferred: model/effort tuning, universal overhead thresholds, independent benchmark replication and a consumer implementation trial measuring actual checks, elapsed acceptance time and human rework.

Review applied: quality gates for discoverability, canonical ownership, budgets, edge discipline and domain-design alignment; documentation scope and duplication review; vocabulary check with no new framework term. Acceptance still requires appropriate evidence and all applicable repository gates; safety checks and human-owned semantic choices cannot be waived by the agent.

Repository validation: PASS (exit 0) with `nix shell nixpkgs#yq nixpkgs#ripgrep nixpkgs#python3 -c ./tooling/run-checks.sh` in a temporary Nix environment. Doc budgets, YAML manifests, map coverage, internal links, core-pack layout and source-ingestion boundaries passed. `git diff --check` passed; frozen submitted inputs, unchanged candidate leaf hashes, all eight output hashes and execution metadata were verified. Raw pilot outputs remain ignored under `.pi/evaluations/agent-work-proportionality/`; the effective-system isolation limitation above is not erased by these checks.

## Second-pass follow-up

`docs/research/agent-work-proportionality-second-pass.md` records the subsequently authorized discoverability/default refinement and six executable synthetic-consumer runs. It captures identical effective prompts and empty append-system inputs before inference, without rewriting the earlier CLI pilot. The first-pass line counts, frozen hashes and observations above describe that earlier checkpoint; the second pass advances the working guidance. Retrieval improved in the small sample, but actual check selection was already adequate at baseline and no speedup is claimed. Production consumers and human rework remain unmeasured.

## Related docs

- `docs/research/source-inventory.md`
- `docs/research/source-canonical-change-proposals.md`
- `docs/research/source-ingestion-workflow.md`
- `docs/research/source-review-workflow.md`
- `docs/adr/0006-agent-operability-boundary.md`
- `docs/adr/0007-agent-enable-domain-design.md`
- `context/principles/06-deep-modules-and-information-hiding.md`
- `context/playbooks/03-workflow-and-state-modeling-playbook.md`
- `context/review/01-quality-gates.md`
