# Inbox - Zero-Friction Knowledge Capture

The inbox is your **staging area** for unorganized knowledge. Drop files here without worrying about structure.

## How It Works

### 1. Drop Files

```bash
# PDFs, datasheets, manuals, emails
cp ~/Downloads/datasheet.pdf inbox/raw-artifacts/

# Quick notes, thoughts, ideas
echo "Quick note about X" > inbox/raw-notes/note.txt

# No structure needed - just dump!
```

### 2. Ask Claude to Organize

```
"Help me organize inbox/"
```

### 3. Claude Organizes

Claude will:
1. Read all files in `raw-artifacts/` and `raw-notes/`
2. Analyze content and suggest structure
3. Move files to appropriate locations in `kb-monorepo/`
4. Update `projects-index.md` if new projects found
5. Create metadata files for new projects
6. Empty the `temp/` folder

## Directory Structure

```
inbox/
├── raw-artifacts/        # PDFs, files, datasheets, emails
├── raw-notes/            # Quick notes, thoughts, ideas
├── DailyNotes/           # (Reference only - managed in kb-monorepo)
├── Hubs/                 # (Reference only - future navigation)
├── Files/                # (Reference only - organized into kb-monorepo)
└── README.md             # This file
```

## What Gets Organized Where

| Source | Destination | Example |
|--------|-------------|---------|
| PDFs, papers | `kb-monorepo/artifacts/papers/` | Research papers, whitepapers |
| Manuals, docs | `kb-monorepo/artifacts/manuals/` | Product manuals, datasheets |
| Email chains | `kb-monorepo/artifacts/vendor-support/` | Support conversations |
| Project notes | `kb-monorepo/projects-meta/` | Project planning, decisions |
| Quick notes | `kb-monorepo/knowledge/` or `projects-meta/` | Depends on content |
| Sketches | `kb-monorepo/artifacts/hand-drawn/` | Hand-drawn diagrams |
| Configs | `kb-monorepo/artifacts/infrastructure/` | Server configs, templates |

## Tips

1. **Don't overthink** - Just drop files here
2. **Batch organize** - Wait until you have several files before organizing
3. **Trust Claude** - Let Claude suggest the structure
4. **Iterate** - Structure will improve over time

## When to Use Inbox vs Direct Add

**Use Inbox When:**
- You don't know where something belongs
- You want to capture quickly without thinking
- You have multiple files to organize at once

**Add Directly When:**
- You know exactly where it belongs
- You're actively working on a project
- You want immediate organization

Both approaches work! Use whatever feels natural.

---

**Last updated**: 2025-12-11
