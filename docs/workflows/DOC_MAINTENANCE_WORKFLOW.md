# Documentation Maintenance Workflow

## Goal

Keep docs accurate and small enough for both humans and agents.

## Update Policy

- Update only impacted docs, not entire corpus
- Enforce max size per document:
  - index docs: <= 250 lines
  - system docs: <= 400 lines
  - file docs: <= 250 lines
  - function docs: <= 500 lines per subsystem file
- If a doc exceeds limit, split it immediately

## Change-Driven Steps

1. Identify changed subsystem(s)
2. Update symbol index entries in `../index/SYMBOL_INDEX.md`
3. Update affected system doc in `../systems/`
4. Update file/function docs in `../reference/`
5. If architecture decision changed, add new ADR in `../decisions/`
6. Add `LastVerified` date where edited

## PR Checklist (Copy/Paste)

- [ ] I updated symbol index for new/changed entrypoints
- [ ] I updated only relevant system/file/function docs
- [ ] No updated doc exceeds line budget
- [ ] I created/updated ADR if this changed architecture or policy
- [ ] I removed or archived stale duplicated content

## Agent Retrieval Strategy

Recommended reading order for AI agents:
1. `../index/PROJECT_MAP.md`
2. `../index/SYMBOL_INDEX.md`
3. Matching subsystem doc(s) in `../systems/`
4. Matching file docs in `../reference/files/`
5. Matching function docs in `../reference/functions/`

Avoid reading full corpus unless explicitly requested.
