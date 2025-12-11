# Obsidian Vault Integration (Optional)

This document explains how to integrate an Obsidian vault with your knowledgebase for mobile-friendly knowledge access and daily note capture.

## Overview

The knowledgebase can optionally be integrated with Obsidian to provide:
- Mobile-friendly markdown editing via Obsidian mobile app
- Daily notes capture on-the-go
- Cloud sync (via Obsidian Sync or cloud storage like Google Drive/Dropbox)
- Rich markdown viewing with Obsidian's rendering

## How It Works

```
Obsidian Vault (Cloud Synced)
     ↓ (you capture daily notes)
kb-monorepo/daily-notes/ (staging area)
     ↓ (process daily/weekly)
kb-monorepo/knowledge/ (organized topics)
     ↓
kb-monorepo/projects-meta/ (linked to projects)
     ↓
kb-monorepo/artifacts/ (referenced as needed)
```

### Workflow

1. **Capture**: Use Obsidian mobile app to capture daily notes, thoughts, ideas
2. **Sync**: Notes sync to cloud storage (Google Drive, Dropbox, etc.)
3. **Import**: Copy daily notes to `kb-monorepo/daily-notes/YYYY-MM/`
4. **Process**: Ask Claude: "Process daily notes from [date range]"
5. **Extract**: Claude extracts insights and creates organized knowledge files
6. **Organize**: Insights move to `knowledge/`, tasks to `projects-meta/`
7. **Reference**: Original daily notes stay in `daily-notes/` for reference

## Setup Steps

### 1. Install Obsidian

Download from: https://obsidian.md/

Available for:
- Windows, Mac, Linux (desktop)
- iOS, Android (mobile)

### 2. Choose Sync Method

**Option A: Obsidian Sync (Paid)**
- Official Obsidian service
- End-to-end encryption
- Automatic sync across devices
- $8/month

**Option B: Cloud Storage (Free)**
- Use Google Drive, Dropbox, iCloud, etc.
- Sync Obsidian vault folder to cloud
- Access on mobile via cloud storage app
- Manual copy to kb-monorepo

### 3. Create Daily Notes Template (Optional)

In Obsidian settings:
1. Enable "Daily notes" core plugin
2. Set template location (e.g., `Templates/daily-note-template.md`)
3. Create template:

```markdown
---
created: {{date:YYYY-MM-DD}}
tags:
  - daily-notes
---

# {{date:YYYY-MM-DD}}

## Notes

## Tasks
- [ ]

## Ideas

## Learning

```

### 4. Organize Daily Notes by Month

Structure your Obsidian vault:
```
ObsidianVault/
├── DailyNotes/
│   ├── 2025-01/
│   ├── 2025-02/
│   └── ...
├── Templates/
└── ...
```

### 5. Import to Knowledgebase

Periodically copy daily notes to kb-monorepo:

```bash
# Manual copy
cp -r ObsidianVault/DailyNotes/2025-12/ kb-monorepo/daily-notes/2025-12/

# Or use rsync for incremental sync
rsync -av ObsidianVault/DailyNotes/ kb-monorepo/daily-notes/
```

### 6. Process with Claude

Ask Claude to process your notes:

```
"Process daily notes from 2025-12-01 to 2025-12-10"
```

Claude will:
1. Read daily notes in `kb-monorepo/daily-notes/`
2. Extract insights, patterns, learnings
3. Create or update knowledge files in `kb-monorepo/knowledge/`
4. Add tasks to `kb-monorepo/projects-meta/`
5. Update `kb-monorepo/daily-notes/processing-log.md`

## Processing Log

The `kb-monorepo/daily-notes/processing-log.md` tracks:
- Date range processed
- Key themes extracted
- New knowledge topics created
- Tasks added to projects
- Lessons learned documented

## Benefits

### Mobile Capture
- Capture thoughts anywhere via Obsidian mobile app
- No need for laptop to add knowledge
- Notes sync automatically to cloud

### Flexible Processing
- Process daily, weekly, or monthly based on volume
- No fixed schedule required
- Original notes stay chronological for reference

### Permanent Record
- Daily notes never deleted
- Full history of daily captures
- Easy to search and reference

### Organized Knowledge
- Insights extracted to proper knowledge topics
- Tasks linked to projects
- Artifacts referenced as needed

## Tips

1. **Keep daily notes simple** - Don't worry about structure, just capture
2. **Process regularly** - Weekly processing prevents backlog
3. **Use tags liberally** - Makes extraction easier (`#idea`, `#task`, `#learning`)
4. **Link to projects** - Mention project names in daily notes for context
5. **Review processing log** - Track what's been extracted

## Example Daily Note

```markdown
---
created: 2025-12-11
tags:
  - daily-notes
---

# 2025-12-11

## Notes
- Discovered new approach for handling database migrations
- Useful pattern: separate schema changes from data migrations

## Tasks
- [ ] Update project-alpha to use new migration pattern
- [ ] Document migration best practices

## Ideas
- Create reusable migration template
- Add migration testing to CI/CD

## Learning
- Migration rollback is easier when schema and data are separate
- Always test migrations on staging first
```

After processing, Claude would:
- Create `knowledge/databases/migration-patterns.md`
- Add tasks to `projects-meta/project-alpha-meta.md`
- Create template in `artifacts/templates/migration-template.md`
- Update processing log

## Advanced: Obsidian Plugins

Optional plugins to enhance workflow:

- **Dataview** - Query daily notes programmatically
- **Templater** - Advanced template support
- **Calendar** - Visual calendar for daily notes
- **Tag Wrangler** - Manage tags across vault
- **Advanced Tables** - Better table editing

---

**Last updated**: 2025-12-11
