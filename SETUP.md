# Knowledgebase Setup Guide

Welcome! This guide walks you through setting up and using your new knowledge base.

## Current Status

Your knowledge base structure is ready:

```
Knowledgebase/
├── inbox/                  (ready for dumping files)
├── project-repos/          (ready for projects)
└── kb-monorepo/            (git initialized, ready to populate)
```

## Next Steps

### 1. Initialize Git Repositories

**Parent repo**:
```bash
cd /path/to/Knowledgebase
git init
git add .
git commit -m "Initialize knowledgebase structure"
```

**KB Monorepo**:
```bash
cd kb-monorepo
git init
git add .
git commit -m "Initialize knowledge base structure"
```

### 2. Understanding the Inbox

Your **inbox/** folder is for dumping knowledge without organizing:

```bash
# Drop files here
cp ~/Downloads/datasheet.pdf Knowledgebase/inbox/raw-artifacts/
cp ~/notes.txt Knowledgebase/inbox/raw-notes/

# When ready, ask Claude
# "Help me organize inbox/"

# Claude will:
# - Read all files
# - Suggest where they belong
# - Move and organize them
# - Update indexes
```

See `inbox/README.md` for details.

### 3. Add Initial Knowledge or Projects

Choose what to do first:

**Option A: Use inbox (recommended for unstructured knowledge)**
- Dump existing files into `inbox/` without organizing
- Ask Claude to organize them
- Zero friction, automatic structure discovery

**Option B: Add directly to kb-monorepo**
- Organize existing notes/docs into `kb-monorepo/knowledge/`
- Organize existing PDFs/manuals into `kb-monorepo/artifacts/`
- Create metadata files for existing projects
- Good if you already know the structure

**Option C: Start with empty structure**
- Just start using the structure
- Add files as you work on projects
- Claude will help you organize

### 4. Create Your First Project (Optional)

```bash
# Create a new project repo
mkdir project-repos/my-first-project
cd project-repos/my-first-project
git init
echo "# My First Project" > README.md
git add . && git commit -m "Initialize project"

# Go back and create metadata
cd ../../kb-monorepo
```

Create `projects-meta/my-first-project-meta.md`:
```markdown
---
title: "My First Project"
tags:
  - project
created: 2025-12-11
updated: 2025-12-11
status: active
---

# My First Project

## Status
- **Current**: Starting up
- **Started**: 2025-12-11

## Description
[Brief description of what this project does]

## Related Knowledge
[Links to relevant knowledge topics, if any]

## Related Artifacts
[Links to relevant artifacts, if any]
```

Then update `projects-index.md` to add your project.

### 5. Set Up Backup with rclone (Optional)

If you haven't already:

```bash
# Configure rclone with your cloud provider
rclone config

# Test backup
rclone sync /path/to/Knowledgebase/ remote:backups/knowledgebase/ --dry-run

# If it looks good, run actual sync
rclone sync /path/to/Knowledgebase/ remote:backups/knowledgebase/

# Schedule regular backups (add to crontab or systemd timer)
# Example: every day at 2 AM
# 0 2 * * * rclone sync /path/to/Knowledgebase/ remote:backups/knowledgebase/
```

### 6. Start Using with Claude

You can now ask Claude:
- "Help me organize inbox/" — organize dumped files
- "What's in my knowledge base?" — overview
- "Show me how I solved X before" — find patterns
- "Help me organize a new project" — structure setup
- "Find artifacts related to Y" — search artifacts
- "What projects are currently active?" — status check

---

## Directory Overview

### inbox/

Your staging area for unorganized knowledge.

**Getting started:**
- Drop files here without organizing
- Use `raw-artifacts/` for PDFs, emails, files
- Use `raw-notes/` for quick notes and thoughts
- Ask Claude to organize when ready

**Example:**
```bash
cp ~/Downloads/datasheet.pdf inbox/raw-artifacts/
echo "Quick note about X" > inbox/raw-notes/note.txt
# Then: "Help me organize inbox/"
```

See `inbox/README.md` for full details.

### knowledge/
Your reusable knowledge, organized by topic.

**Getting started:**
- Create a folder for each topic (e.g., `python/`, `databases/`)
- Add markdown files with patterns, tips, lessons learned
- Include a `README.md` in each topic folder
- Add frontmatter to all markdown files

**Example:**
```bash
mkdir knowledge/python
cat > knowledge/python/README.md << 'EOF'
---
title: "Python Patterns & Tips"
tags:
  - python
  - reference
created: 2025-12-11
updated: 2025-12-11
status: active
---

# Python Patterns & Tips

This folder contains reusable patterns and tips for Python development.

## Contents
- [Testing Patterns](testing-patterns.md)
- [Error Handling](error-handling.md)
EOF
```

### artifacts/
PDFs, manuals, email chains, configs, templates, etc.

**Getting started:**
- Create subfolders by type/source (manuals/, vendor-support/, infrastructure/)
- Use descriptive names
- Optional: Create `README.md` to document what's inside

**Example:**
```bash
mkdir -p artifacts/manuals
mkdir -p artifacts/vendor-support
mkdir -p artifacts/infrastructure
```

### projects-meta/
Metadata about each of your projects.

**Getting started:**
- Create one `.md` file per project
- Use consistent naming: `project-name-meta.md`
- Include frontmatter with status, tags, dates
- Include related knowledge and artifact links

**Example:**
```bash
cat > projects-meta/my-project-meta.md << 'EOF'
---
title: "My Project"
tags:
  - project
  - active
created: 2025-12-11
updated: 2025-12-11
status: active
---

# My Project

## Status
- **Current**: Active development
- **Started**: 2025-12-11

## Related Knowledge
[Links]

## Decisions
[Key technical decisions and why]

## Lessons Learned
[What you figured out]
EOF
```

### projects-index.md
Central index of all your projects. Update this whenever you:
- Start a new project
- Change a project's status
- Archive a project

**Getting started:**
- Use it as a reference to quickly find projects
- Update it as you work (don't have to be perfect)

---

## Tips for Success

1. **Start simple** - Don't over-organize. Add structure as you go.

2. **Update as you work** - After finishing a feature, add what you learned to `projects-meta/`.

3. **Link generously** - Use markdown links to connect projects → knowledge → artifacts.

4. **Ask Claude** - Your librarian can help you find and organize things.

5. **Regular backups** - Set up rclone sync regularly (daily recommended).

6. **Let it evolve** - Your structure will grow naturally. That's fine.

---

## Common Questions

**Q: Should I put code in kb-monorepo?**
A: No. Code goes in `project-repos/` (separate git repos). KB-monorepo is for knowledge, artifacts, and metadata.

**Q: Can I share a project repo without sharing kb-monorepo?**
A: Yes! Projects are in `project-repos/` and can be shared independently. KB-monorepo stays on your machine.

**Q: What if I have tons of existing files?**
A: Start by putting them in `artifacts/`. Organize later as you use them. Claude can help you find and reorganize.

**Q: How do I handle sensitive files (passwords, keys)?**
A: Use encryption or keep them outside the repo. Mark them in metadata if you store them in artifacts.

**Q: Can I rename folders later?**
A: Yes. Git doesn't track folder structure, only files. Feel free to reorganize.

---

## Need Help?

Ask Claude:
- "How do I organize X?"
- "Where should I store Y?"
- "What's the best way to structure Z?"

Claude has full access to this structure and can help you make it work for your workflow.

---

## Reference: Abbreviations & Standards

### "kb" = knowledgebase

Throughout this system and in future documentation, **"kb"** is the standard abbreviation for "knowledgebase". Use it consistently in:
- Folder names: `kb-monorepo/`
- Conversation: "organize my kb", "add to kb"
- Documentation: "kb artifact", "kb knowledge"
- Aliases: `alias kbfind='...'`

This keeps communication concise and consistent with your system.

---

**Last updated**: 2025-12-11
