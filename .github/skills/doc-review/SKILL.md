---
name: doc-review
description: Review a documentation file in the planning folder and append questions, clarifications, feedback, and simplification opportunities
---

# Planning Document Review

Use this skill when asked to review a planning document and add review feedback to the document.

## Arguments

`$ARGUMENTS` must identify a file in `planning/`.

- Accept a bare file name, such as `MARKET_DATA_SUMMARY.md`.
- Also accept a path relative to the repository root, such as `planning/MARKET_DATA_SUMMARY.md`.
- If no argument is provided, stop and ask the user for the planning document to review.
- Resolve the path so it remains inside `planning/`. Do not read or modify files outside that directory.

## Review workflow

1. Read the target document completely and keep the project context in mind.
2. Check for:
   - Internal contradictions or duplicate requirements.
   - Ambiguous terms and undefined defaults.
   - Missing acceptance criteria or testable behavior.
   - Missing inputs, outputs, errors, or edge cases.
   - Dependencies that are omitted or described inconsistently.
   - Requirements that may be unnecessarily complex for this project's scope.
   - Parts that conflict with `planning/PLAN.md` or the existing implementation.
3. Avoid rewriting the original documentation or making decisions on behalf of the user.
4. Add a new section at the very end of the file.
5. Preserve any existing review section; append a new heading only when no compatible section is present.

## Required section format

Use this heading when adding feedback:

```markdown
## Questions, Clarifications, and Simplification Opportunities
```

Under the heading, group findings into these categories when applicable:

```markdown
### Questions and Clarifications

- [ ] <A precise question or missing decision>.
- [ ] <A conflicting requirement, with references to the relevant sections>.

### Feedback

- <An evidence-based issue or risk>.
- <An unclear behavior that could affect implementation or testing>.

### Simplification Opportunities

- <A smaller or clearer alternative>.
- <A component, requirement, or process that may be unnecessary>.
```

Do not include findings with no clear basis in the document. Use file-specific section or heading references, not unsupported implementation assumptions.

## Quality bar

- Prefer actionable questions over generic observations.
- Distinguish confirmed issues from uncertainties.
- State the trade-off and the likely benefit of every simplification suggestion.
- Keep the appendix concise; omit an entire category if it has no findings.
- Do not add implementation code or change existing requirements.
