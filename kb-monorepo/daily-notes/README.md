# Daily Notes

This directory contains daily captures from your Obsidian vault (optional integration).

## Purpose

Daily notes are a **staging area** for unstructured daily input:
- Thoughts and ideas
- Tasks and TODOs
- Quick learnings
- Meeting notes
- Random observations

## Structure

```
daily-notes/
├── 2025-01/              # Organized by month
│   ├── 2025-01-01.md
│   ├── 2025-01-02.md
│   └── ...
├── 2025-02/
├── README.md             # This file
└── processing-log.md     # Track what's been processed
```

## Workflow

### 1. Capture (Daily)

Capture notes in your Obsidian vault or directly here:

```markdown
---
created: 2025-12-11
tags:
  - daily-notes
---

# 2025-12-11

## Notes
- Quick observation about X
- Discovered Y

## Tasks
- [ ] Follow up on Z

## Ideas
- What if we tried A?

## Learning
- Learned B today
```

### 2. Import (Periodic)

If using Obsidian vault synced to cloud:

```bash
# Copy from Obsidian to kb-monorepo
rsync -av ~/ObsidianVault/DailyNotes/ kb-monorepo/daily-notes/

# Or manual copy
cp -r ~/ObsidianVault/DailyNotes/2025-12/ kb-monorepo/daily-notes/2025-12/
```

### 3. Process (Flexible Schedule)

Ask Claude to process notes:

```
"Process daily notes from 2025-12-01 to 2025-12-10"
```

Claude will:
1. Read daily notes in specified range
2. Extract insights and identify patterns
3. Create/update knowledge files in `knowledge/`
4. Add tasks to `projects-meta/`
5. Update `processing-log.md`

### 4. Extraction Flow

```
daily-notes/2025-12/2025-12-11.md
  ↓ (extract insights)
knowledge/domain/new-insight.md
  ↓ (extract tasks)
projects-meta/project-name-meta.md
  ↓ (log processing)
processing-log.md
```

## Processing Frequency

Choose what works for you:
- **Daily** - Process each day (high volume capture)
- **Weekly** - Process at end of week (moderate volume)
- **Monthly** - Process at end of month (low volume)
- **On-demand** - Process when you have time

**No fixed schedule required!** Process when it makes sense.

## What Gets Extracted

### Knowledge
- Patterns and insights
- Lessons learned
- Technical discoveries
- Best practices

**Destination:** `knowledge/domain/topic.md`

### Tasks
- Action items
- TODOs
- Follow-ups
- Decisions needed

**Destination:** `projects-meta/project-name-meta.md`

### Artifacts
- References to external resources
- Links to tools or documentation
- Bookmarks

**Destination:** `references/category.md`

## Original Notes Preserved

- Daily notes are **never deleted**
- Original notes stay chronological
- Easy to search and reference
- Full history of daily captures

## Tips

1. **Don't worry about structure** - Just capture thoughts
2. **Use consistent format** - Makes extraction easier
3. **Tag liberally** - Use `#idea`, `#task`, `#learning`
4. **Link to projects** - Mention project names for context
5. **Process regularly** - Prevents backlog buildup
6. **Review processing log** - Track what's been extracted

## Example Daily Note

```markdown
---
created: 2025-12-11
tags:
  - daily-notes
---

# 2025-12-11

## Notes
- Found new approach for handling async operations in Python
- Pattern: use context managers for resource cleanup

## Tasks
- [ ] Refactor project-alpha to use new async pattern
- [ ] Document async best practices

## Ideas
- Create reusable async template
- Add async testing examples

## Learning
- Context managers work great with async/await
- Always test timeout behavior

## Projects
- project-alpha: Made progress on API endpoints
- project-beta: Planning phase, need to define requirements
```

After processing:
- `knowledge/python/async-patterns.md` created
- Tasks added to `projects-meta/project-alpha-meta.md`
- Template created in `artifacts/templates/async-template.py`
- Processing log updated

---

**Last updated**: 2025-12-11
