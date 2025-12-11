# Knowledgebase

A personal knowledge management system combining independent software projects with shared knowledge, artifacts, and project metadata.

## Structure

```
Knowledgebase/
├── inbox/                      # Your knowledge dump (staging area)
│   ├── raw-artifacts/         # Drop PDFs, emails, files here
│   ├── raw-notes/             # Drop quick notes, thoughts here
│   └── README.md              # How to use the inbox
│
├── project-repos/              # All software project repositories
│   ├── project-alpha/          # Your projects (each is its own git repo)
│   ├── project-beta/
│   └── ...
│
└── kb-monorepo/                # Knowledge & artifacts (git repo)
    ├── knowledge/              # Topics, patterns, lessons
    ├── artifacts/              # PDFs, manuals, emails, configs, docs
    ├── projects-meta/          # Project notes, status, lessons learned
    ├── projects-index.md       # Index of all project repos
    └── README.md               # Detailed kb-monorepo documentation
```

## Quick Start

### Clone or Initialize

```bash
# Option 1: Clone an existing knowledgebase
git clone <your-knowledgebase-url> Knowledgebase
cd Knowledgebase

# Option 2: Start from seed (this template)
git clone <knowledgebase-seed-url> my-knowledgebase
cd my-knowledgebase
./setup.sh  # Initialize structure

# Initialize kb-monorepo
cd kb-monorepo
git init
git add .
git commit -m "Initialize knowledge base"

# Add your first project repo
cd ../project-repos
mkdir my-first-project
cd my-first-project
git init
echo "# My First Project" > README.md
git add . && git commit -m "Initialize project"
```

### Your Workflow

1. **Dump knowledge**: Drop files in `inbox/` without worrying about structure
2. **Ask Claude to organize**: "Help me organize inbox/"
3. **Claude organizes**: Reads, suggests structure, moves files, updates indexes
4. **Work on projects**: Edit code in `project-repos/project-name/`
5. **Build on knowledge**: Reference kb-monorepo when working on projects
6. **Commit separately**: Each git repo tracked independently

**Or if you know where something goes:**
- Add directly to `kb-monorepo/`
- No friction either way—inbox is optional

### Commit & Push

```bash
# Projects
cd project-repos/project-alpha
git add . && git commit -m "message" && git push

# Knowledge base
cd ../../kb-monorepo
git add . && git commit -m "message" && git push

# Parent tracking
cd ..
git add . && git commit -m "Updated structure" && git push
```

## Key Concepts

### Independent Projects

Each project in `project-repos/` is a **separate git repository**. This means:
- You can share individual projects with colleagues
- Projects can have different git histories
- No coupling between projects

### Shared Knowledge & Artifacts

Everything in `kb-monorepo/` is **shared context** for all projects:
- **knowledge/**: Reusable patterns, lessons, domain knowledge
- **artifacts/**: PDFs, manuals, vendor docs, email chains, configs
- **projects-meta/**: Notes about each project, status, lessons learned

### Inbox - No-Friction Knowledge Capture

The `inbox/` folder is your staging area:
- **Drop files here** without organizing
- **Ask Claude** to organize when ready
- **Zero structure required** - just capture knowledge
- Keeps kb-monorepo clean while letting you dump freely

See `inbox/README.md` for details.

### Claude as Librarian

Claude Code has access to this entire structure. You can ask:
- "Help me organize inbox/"
- "Show me how I solved X before"
- "Find projects related to Y"
- "What artifacts do I have for Z?"

## Backup & Sync

Entire `Knowledgebase/` folder can be backed up with rclone:

```bash
rclone sync ~/path/to/Knowledgebase/ remote:backups/knowledgebase/
```

This backs up:
- Git history of kb-monorepo
- Git history of project repos
- All artifacts and knowledge

## Getting Help

- See `kb-monorepo/README.md` for detailed structure and guidelines
- See `kb-monorepo/projects-index.md` for list of all projects
- Ask Claude: "How do I organize X?" or "What's in the knowledge base about Y?"

---

**Last updated**: 2025-12-11
