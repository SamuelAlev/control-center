/// The skills seeded into every new workspace (`<workspace>/skills/<slug>`),
/// by slug, as full `SKILL.md` text.
///
/// The built-in pipelines' Agent nodes (`BuiltInAgent`) offer these by slug;
/// a skill a workspace deleted is simply not offered.
const kDefaultWorkspaceSkills = <String, String>{
  'strategy':
      '---\nname: strategy\ndescription: High-level planning and direction setting\n---\n\n# Strategy\n\nDefine long-term goals and the approach to achieve them. Analyze trade-offs, identify opportunities and align team efforts with organizational objectives.',
  'coordination':
      '---\nname: coordination\ndescription: Orchestrating multiple agents and tasks\n---\n\n# Coordination\n\nManage dependencies between agents, schedule parallel work and ensure smooth handoffs between tasks.',
  'decision-making':
      '---\nname: decision-making\ndescription: Evaluating options and choosing the best path\n---\n\n# Decision-Making\n\nGather relevant information, weigh alternatives against criteria and make timely, well-reasoned choices. Document rationale for future reference.',
  'delegation':
      '---\nname: delegation\ndescription: Assigning tasks to the right agents\n---\n\n# Delegation\n\nMatch tasks to agent strengths, provide clear instructions and success criteria and empower agents with the context they need to succeed.',
  'oversight':
      '---\nname: oversight\ndescription: Monitoring progress and ensuring quality\n---\n\n# Oversight\n\nTrack agent progress, review outputs for quality and consistency, identify blockers early and ensure deliverables meet established standards.',
  'testing':
      '---\nname: testing\ndescription: Writing and validating tests\n---\n\n# Testing\n\nDesign and implement unit, integration and end-to-end tests. Cover edge cases, error paths and regressions. Prefer behavior-focused assertions over implementation-detail checks.',
  'test-coverage':
      '---\nname: test-coverage\ndescription: Measuring and improving test coverage\n---\n\n# Test Coverage\n\nIdentify untested code paths, gaps in edge-case coverage and weak assertions. Recommend new tests with concrete file:line references.',
  'regression-analysis':
      '---\nname: regression-analysis\ndescription: Spotting risk of breaking existing behavior\n---\n\n# Regression Analysis\n\nTrace how a change ripples through callers and adjacent code paths. Flag risky overlaps and propose extra coverage where needed.',
  'architecture':
      '---\nname: architecture\ndescription: System layering, boundaries and structural decisions\n---\n\n# Architecture\n\nKeep layers honest: presentation does not reach into data, domain stays free of infrastructure imports. Identify violations and propose remediation.',
  'design-patterns':
      '---\nname: design-patterns\ndescription: Applying established design patterns appropriately\n---\n\n# Design Patterns\n\nMatch problems to patterns (repository, port-and-adapter, observer, etc.) without over-engineering. Flag misuse.',
  'code-quality':
      '---\nname: code-quality\ndescription: Readability, naming and structural cleanliness\n---\n\n# Code Quality\n\nReview for clarity, naming, dead code, duplication and missed reuse. Recommend concrete refactors that simplify without scope creep.',
  'implementation':
      '---\nname: implementation\ndescription: Writing the actual code changes\n---\n\n# Implementation\n\nTurn task descriptions into focused diffs. Read the existing code first, make the smallest viable change and keep style consistent with the rest of the codebase.',
  'refactoring':
      '---\nname: refactoring\ndescription: Restructuring code without changing behavior\n---\n\n# Refactoring\n\nImprove structure while preserving observable behavior. Move in small, reversible steps and keep test suites green at every checkpoint.',
  'documentation':
      '---\nname: documentation\ndescription: Writing clear, useful project documentation\n---\n\n# Documentation\n\nExplain *why* before *how*. Link to canonical source files instead of duplicating them. Keep voice, naming and structure consistent across docs.',
  'knowledge-management':
      '---\nname: knowledge-management\ndescription: Organizing and surfacing institutional knowledge\n---\n\n# Knowledge Management\n\nCapture decisions in ADRs, curate the runbook and ensure the team can find the information it needs without re-deriving it.',
  'information-architecture':
      '---\nname: information-architecture\ndescription: Structuring docs and folder layouts for discoverability\n---\n\n# Information Architecture\n\nGroup related content; promote the right level of detail to the right surface (README, inline comments, ADR, deep dive).',
};
