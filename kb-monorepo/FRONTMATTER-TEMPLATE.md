# Frontmatter Template

All markdown files in `kb-monorepo/` MUST include YAML frontmatter at the beginning of the file.

## Basic Template

```yaml
---
title: "Article Title"
tags:
  - tag1
  - tag2
created: YYYY-MM-DD
updated: YYYY-MM-DD
status: active
---
```

## Required Fields

| Field | Type | Description | Example |
|-------|------|-------------|---------|
| `title` | String | Human-readable title | `"Python Testing Patterns"` |
| `tags` | Array | 2-3 relevant tags | `[python, testing, tutorial]` |
| `created` | Date | Creation date (YYYY-MM-DD) | `2025-12-11` |
| `updated` | Date | Last update date | `2025-12-11` |
| `status` | String | Document status | `active`, `draft`, `archived` |

## Optional Fields

| Field | Type | Description | Example |
|-------|------|-------------|---------|
| `related` | Array | Related topics/files | `[python/async, testing/pytest]` |
| `author` | String | Author name | `"Your Name"` |
| `project` | String | Related project | `"project-alpha"` |
| `summary` | String | Brief summary | `"Guide to testing patterns"` |

## Standard Tags

### Content Type Tags

Use **one** of these to describe the content type:

- `deep-dive` - In-depth research or investigation
- `research` - Research results and findings
- `tutorial` - Step-by-step guides
- `reference` - Lookup tables, cheat sheets
- `template` - Reusable patterns, boilerplate
- `tools` - Tool references and comparisons
- `guide` - How-to guides and instructions
- `notes` - Quick notes and observations

### Domain Tags

Use domain-specific tags based on your knowledge areas:

- `python`, `javascript`, `rust`, `go` - Programming languages
- `linux`, `windows`, `macos` - Operating systems
- `devops`, `docker`, `kubernetes` - DevOps and infrastructure
- `databases`, `sql`, `nosql` - Database technologies
- `ai-ml`, `machine-learning` - AI and ML topics
- `networking`, `security` - Network and security
- `testing`, `ci-cd` - Testing and deployment
- Add your own as needed!

### Status Values

- `active` - Current, maintained content
- `draft` - Work in progress
- `archived` - Reference only, not updated

## Examples

### Example 1: Tutorial

```yaml
---
title: "Python Async Patterns"
tags:
  - python
  - tutorial
  - async
created: 2025-12-11
updated: 2025-12-11
status: active
related:
  - python/testing
  - python/performance
---

# Python Async Patterns

[Content here...]
```

### Example 2: Research

```yaml
---
title: "Database Migration Strategies"
tags:
  - research
  - databases
  - devops
created: 2025-12-11
updated: 2025-12-11
status: active
project: "project-alpha"
---

# Database Migration Strategies

[Content here...]
```

### Example 3: Reference

```yaml
---
title: "Linux Networking Commands"
tags:
  - reference
  - linux
  - networking
created: 2025-12-11
updated: 2025-12-11
status: active
---

# Linux Networking Commands

[Content here...]
```

### Example 4: Project Metadata

```yaml
---
title: "Project Alpha"
tags:
  - project
  - active
  - python
created: 2025-12-11
updated: 2025-12-11
status: active
---

# Project Alpha

## Status
[Status information...]
```

### Example 5: Contact

```yaml
---
title: "Jane Doe"
tags:
  - contact
  - collaborator
created: 2025-12-11
updated: 2025-12-11
status: active
---

# Jane Doe

[Contact information...]
```

## Tag Management

Before creating new tags:
1. Check `TAGS-INDEX.md` for existing tags
2. Use existing tags when possible
3. Follow naming conventions:
   - Lowercase only
   - Use hyphens for multi-word: `machine-learning`
   - Prefer plural for general topics: `tools` not `tool`
   - Use `/` for hierarchical: `python/async`

## When to Update

Update the `updated` field when:
- Content is modified
- Links are added or changed
- Tags are updated
- Status changes

Keep `created` field unchanged - it represents the original creation date.

## Validation

To check if your frontmatter is valid:

```bash
# Check if file has frontmatter
head -10 file.md | grep -A 5 "^---$"

# Validate YAML syntax (if you have yq installed)
yq eval file.md
```

## Benefits of Frontmatter

1. **Searchability** - Find files by tags, status, dates
2. **Organization** - Automatic categorization
3. **Metadata** - Track creation and updates
4. **Consistency** - Standardized structure
5. **Tooling** - Enables automation and indexing

---

**Last updated**: 2025-12-11
