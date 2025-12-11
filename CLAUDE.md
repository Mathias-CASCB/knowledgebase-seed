# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

The Knowledgebase is a **personal knowledge management system** combining independent software projects with shared knowledge, artifacts, and project metadata. It uses a three-tier structure:

1. **Parent Git Repo** (`/`) - Tracks the overall structure and serves as entry point
2. **KB-Monorepo** (`kb-monorepo/`) - Shared knowledge, artifacts, and project metadata (separate git repo)
3. **Project Repos** (`project-repos/`) - Individual software projects, each with its own git repo

This separation allows:
- Projects to be developed independently with separate git histories
- Shared knowledge to be centrally organized and cross-referenced
- Knowledge to be accessible to all projects without duplication
- Individual projects to be shared without sharing the knowledge base

## Repository Structure

```
Knowledgebase/
├── .git/                          # Parent repo (tracks structure)
├── README.md                      # User guide and quick start
├── SETUP.md                       # Setup instructions and directory details
├── CLAUDE.md                      # This file
├── OBSIDIAN-INTEGRATION.md       # Obsidian vault integration guide
│
├── inbox/                         # Staging area for unorganized knowledge
│   ├── raw-artifacts/            # PDFs, emails, files
│   ├── raw-notes/                # Quick notes and thoughts
│   ├── DailyNotes/               # Daily notes (now managed in kb-monorepo)
│   ├── Hubs/                     # Hub definitions (reference only)
│   ├── Files/                    # Project files (organized into kb-monorepo)
│   └── README.md                 # Inbox workflow guide
│
├── temp/                          # Temporary files (screenshots, downloads, etc.)
│                                  # EMPTIED during reorganization workflows
│
├── kb-monorepo/                   # Knowledge base (separate git repo)
│   ├── daily-notes/              # Daily captures from Obsidian vault
│   │   ├── YYYY-MM/              # Organized by month
│   │   ├── README.md             # Processing workflow
│   │   └── processing-log.md     # Track what's been processed
│   ├── knowledge/                 # Reusable patterns by topic
│   ├── artifacts/                 # Non-code files (papers, hand-drawn, project-files)
│   ├── contacts/                  # People and collaborators
│   ├── references/                # External resource links
│   ├── projects-meta/             # Metadata for each project
│   ├── projects-index.md          # Central index of all projects
│   └── README.md                  # KB-monorepo documentation
│
└── project-repos/                 # Directory for all software projects
    └── [your-projects]/
```

## Key Concepts

### Inbox Workflow (Zero-Friction Knowledge Capture)

The `inbox/` folder is a staging area for unorganized knowledge:

1. **Drop files** without organizing into `raw-artifacts/` (PDFs, files) or `raw-notes/` (text notes)
2. **Ask Claude**: "Help me organize inbox/"
3. **Claude organizes**: reads files, suggests structure, moves them to appropriate locations in kb-monorepo, updates indexes

This allows low-friction knowledge capture without worrying about structure upfront.

### Temp Folder (Disposable Files)

The `temp/` folder is for truly temporary files:

- **Purpose**: Screenshots, downloads, test files, debugging output
- **Lifetime**: Cleared automatically during reorganization workflows
- **Usage**: Save screenshots here for sharing with Claude, then forget about them
- **Not tracked in git**: This folder should be in .gitignore

**When user asks to reorganize or organize inbox, always empty temp/ by deleting all its contents.**

### Project-Repo Separation

Each project in `project-repos/` is a **completely separate git repository**:
- Independent git history, branches, commits
- Can be cloned/shared independently
- No coupling to knowledge base or other projects
- Simplifies collaboration by allowing project-specific repos to be shared with teams

### KB-Monorepo Structure

**daily-notes/** - Daily captures from Obsidian vault:
- Organized by month (YYYY-MM/)
- Staging area for unstructured daily input (thoughts, ideas, tasks, learnings)
- Flexible processing workflow: daily to weekly depending on volume
- Processing converts raw notes to organized knowledge topics
- processing-log.md tracks what's been extracted and organized

**knowledge/** - Organized by topic:
- Create folders by domain (e.g., linux, devops, tools, etc.)
- Each topic gets its own folder with subtopics
- Includes markdown files with patterns, tips, lessons learned
- Each topic folder should have a README.md
- Notes from daily-notes/ are processed into these topics

**artifacts/** - Non-code files organized by type/source:
- papers/ — Academic papers and PDFs
- hand-drawn/ — Sketches, visual notes, diagrams
- project-files/ — Collaborator files and shared resources
- Other categories as needed (manuals, vendor-support, infrastructure, templates, etc.)

**contacts/** - People and collaborators:
- One file per contact (person-name.md)
- Contains: role, organization, research interests, collaboration history
- Links to projects and artifacts when relevant

**references/** - External resource links:
- Bookmarks and links to external tools, services, platforms
- Brief descriptions of what's at each link
- Useful for tools, documentation, services

**projects-meta/** - Metadata about projects:
- One file per project (project-name-meta.md)
- Contains: status, key decisions, lessons learned, links to related knowledge and artifacts
- Referenced by projects-index.md

**projects-index.md** - Central index:
- Lists all projects with links to their metadata and repos
- Updated whenever creating/archiving a project

## Common Development Tasks

### Processing Daily Notes

Daily notes from Obsidian vault are processed into organized knowledge. When user asks to process:

```bash
# User says: "Process daily notes from [date range]"
1. Read daily notes in kb-monorepo/daily-notes/YYYY-MM/
2. Extract insights, identify patterns, recognize key learnings
3. Create new knowledge files or update existing ones in knowledge/
4. Create or update relevant projects-meta/ files with tasks
5. Update daily-notes/processing-log.md with:
   - Date range processed
   - Key themes extracted
   - New knowledge topics created
   - Tasks added to projects
   - Lessons learned documented

# Processing is flexible:
- Can be daily, weekly, monthly - depends on user input volume
- Notes stay chronological (never delete daily notes)
- Only extracted insights move to knowledge/
- Original daily notes remain as reference

# Example extraction flow:
daily-notes/2025-11/2025-11-23.md (raw note about topic X)
  → knowledge/domain/topic/[new-insight].md
  → projects-meta/project-name/meta.md (task added)
  → processing-log.md (entry: "Extracted insight about X")
```

### Organizing Knowledge

```bash
# When user asks to organize inbox or reorganize:
1. Read all files in inbox/raw-artifacts/ and inbox/raw-notes/
2. Suggest structure and new locations in kb-monorepo/
3. Move files appropriately
4. Update projects-index.md if new projects identified
5. Add entries to projects-meta/ for any new projects
6. **EMPTY the temp/ folder** - Remove all temporary files (screenshots, downloads, etc.)

# Example organization flow:
inbox/raw-artifacts/datasheet.pdf → kb-monorepo/artifacts/papers/ or artifacts/manuals/
inbox/raw-artifacts/email-chain.txt → kb-monorepo/artifacts/vendor-support/[issue]/
inbox/raw-notes/project-notes.md → kb-monorepo/projects-meta/project-name-meta.md
temp/screenshot-2025-11-25.png → DELETED (temporary file)
```

### Managing Projects

```bash
# Creating a new project
cd project-repos
mkdir my-new-project
cd my-new-project
git init
echo "# My New Project" > README.md
git add . && git commit -m "Initialize project"

# Creating project metadata
cd ../../kb-monorepo
# Create projects-meta/my-new-project-meta.md with:
# - Status (active/paused/archived)
# - Description
# - Related knowledge links
# - Related artifacts links
# - Key decisions and lessons

# Update projects-index.md to add reference
```

### Working with KB Files

```bash
# Add new knowledge topic
cd kb-monorepo/knowledge
mkdir new-topic
cat > new-topic/README.md << EOF
# Topic Title

## Contents
- [Article 1](article1.md)
- [Article 2](article2.md)
EOF

# Add artifacts
cd ../artifacts
mkdir category-name  # e.g., manuals, vendor-support
# Copy or create files here
```

### Committing Changes

The repository has **separate git repos with independent commits**:

```bash
# Changes to project code
cd project-repos/project-name
git add . && git commit -m "message" && git push

# Changes to knowledge, artifacts, or metadata
cd ../../kb-monorepo
git add . && git commit -m "message" && git push

# Changes to parent structure (rare)
cd ..
git add . && git commit -m "message" && git push
```

**Important**: Do NOT commit changes to `project-repos/` from the parent directory. Projects are independent git repos and must be committed separately.

## Verification and Setup Scripts

### verify-setup.sh

Checks that the knowledge base structure is properly initialized:
```bash
./verify-setup.sh
```

Verifies:
- Parent directory is a git repo
- kb-monorepo exists and is a git repo
- project-repos directory exists
- KB-monorepo subdirectories (knowledge, artifacts, projects-meta) exist
- Key documentation files present

Run after setup or if something feels off.

## Working Guidelines

### Frontmatter for All Markdown Files

**IMPORTANT**: All markdown files created in `kb-monorepo/` MUST include YAML frontmatter following the template in `kb-monorepo/FRONTMATTER-TEMPLATE.md`.

**Required frontmatter structure:**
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

**When creating new markdown files:**
1. Always add frontmatter block at the very beginning (before any content)
2. Use appropriate tags based on content type:
   - `deep-dive` — In-depth research or investigation
   - `research` — Research results and findings
   - `tutorial` — Step-by-step guides
   - `reference` — Lookup tables, cheat sheets
   - `template` — Reusable patterns, boilerplate
   - `tools` — Tool references and comparisons
   - Topic tags: Domain-specific (e.g., `linux`, `devops`, etc.)
3. Set `status` to `active` for current content, `draft` for work-in-progress, `archived` for reference-only
4. Use current date (YYYY-MM-DD format) for `created` and `updated` fields
5. Add `related` field (optional) to link related knowledge areas

**Example:**
```yaml
---
title: "Python Testing Patterns"
tags:
  - deep-dive
  - tutorial
  - python
created: 2025-12-11
updated: 2025-12-11
status: active
related:
  - development/testing
  - tools/pytest
---
```

See `kb-monorepo/FRONTMATTER-TEMPLATE.md` for complete documentation and examples.

### Tag Management and Tag Index

**IMPORTANT**: The knowledge base maintains a centralized tag index at `kb-monorepo/TAGS-INDEX.md` for tag consistency and discoverability.

**Tag Management Rules:**

1. **Always consult TAGS-INDEX.md before creating new tags**
   - Check if a similar tag already exists
   - Use existing tags when possible to maintain consistency
   - Avoid creating duplicate tags

2. **Prefer standard tags over creating new ones**
   - Content type tags: `tools`, `deep-dive`, `tutorial`, `reference`, `template`
   - Topic tags: Domain-specific tags for your knowledge areas
   - Subtopic tags: Use `/` separator for hierarchical tags

3. **Tag naming conventions**
   - Use lowercase
   - Use hyphens for multi-word tags: `electric-vehicles` not `electric_vehicles`
   - Prefer plural for general topics: `tools` not `tool`
   - Use `/` separator for hierarchical tags: `domain/subtopic`

4. **When adding tags to files**
   - Use 2-3 tags per file (avoid over-tagging)
   - Validate tags against TAGS-INDEX.md
   - If creating a new tag, ensure it doesn't duplicate existing tags

5. **After bulk tag operations**
   - Always regenerate TAGS-INDEX.md
   - Update happens after: adding tags to multiple files, renaming tags, removing tags

**Tag Index Maintenance:**

The tag index (`kb-monorepo/TAGS-INDEX.md`) should be regenerated:
- After organizing inbox files
- After processing daily notes
- After bulk tag operations (add/remove/rename)
- When discovering untagged files
- Periodically to keep it current

**Finding Files Without Tags:**

Untagged files should be discovered and tagged regularly:
1. Find untagged files
2. Read the file to understand content
3. Suggest appropriate tags (2-3 tags)
4. Add tags
5. Regenerate TAGS-INDEX.md

### When Organizing Knowledge

- **Keep it simple initially** — Let structure emerge naturally as you add more
- **Link generously** — Use markdown links to connect projects → knowledge → artifacts
- **Update metadata regularly** — After finishing a feature, add lessons to projects-meta/
- **Use clear naming** — Folder and file names should be self-documenting
- **Always add frontmatter** — Every new markdown file in kb-monorepo/ must have YAML frontmatter

### When Referencing Knowledge

- Check `projects-index.md` to find similar past projects
- Read relevant `projects-meta/` files for context and decisions
- Look in `knowledge/` for reusable patterns related to your task
- Reference `artifacts/` if you need vendor docs, configs, or manuals

### Sensitive Information

- Encrypted files should be marked clearly in projects-meta/
- Keep sensitive data outside the repo or use encryption
- Mark sensitive artifacts in metadata
- Do not commit credentials, API keys, or passwords

## Architecture Patterns

### 1. Modular Organization with Cross-References

Knowledge and artifacts are organized by type/topic, not by project. This allows:
- A project to reference multiple knowledge topics
- A knowledge topic to be useful across many projects
- Easy sharing of artifacts across projects
- Clear separation between knowledge and implementation

### 2. Metadata-Driven Project Linking

Projects are indexed centrally via:
- `projects-index.md` — Quick reference and discovery
- `projects-meta/project-name-meta.md` — Detailed status, decisions, lessons
- Back-references from knowledge/artifacts when relevant

This creates a web of connections without hardcoding relationships.

### 3. Inbox as Staging Area

The inbox pattern avoids decision fatigue:
- Low friction for knowledge capture (just drop files)
- Organization happens in batch (ask Claude to organize)
- Automation handles moving and indexing
- Knowledge is discoverable after organization

## Obsidian Integration

The knowledge base can be integrated with an Obsidian vault for mobile-friendly knowledge access and daily capture.

**How it works**:
- User maintains an Obsidian vault (synced to cloud storage)
- Daily notes captured in Obsidian are copied to `kb-monorepo/daily-notes/`
- When user asks to "process daily notes", Claude extracts insights and organizes them
- Extracted knowledge moves to appropriate `knowledge/` topics
- Tasks created and linked to `projects-meta/`
- Original daily notes stay chronological for reference

**Benefits**:
- Capture unstructured thoughts anywhere, anytime
- Mobile access via Obsidian app + cloud sync
- Daily notes become input for knowledge organization
- Flexible processing (no fixed schedule)
- Permanent record of daily captures

**Key files**:
- `kb-monorepo/daily-notes/` — Daily captures organized by month
- `kb-monorepo/daily-notes/processing-log.md` — Track what's been processed
- `OBSIDIAN-INTEGRATION.md` — Full integration documentation

For details, see `OBSIDIAN-INTEGRATION.md` in parent directory.

## Important Notes

- **Project repos are independent** — Do not try to commit `project-repos/` from parent. Use `cd project-repos/project-name && git ...`

- **KB-monorepo is shared context** — All projects reference it. Keep it organized and well-linked.

- **Inbox is staging** — Files are moved to kb-monorepo after organization. It's temporary storage.

- **Daily notes are input** — Process them flexibly (daily, weekly, as needed) to extract organized knowledge.

- **Structure evolves** — Start simple. As usage patterns emerge, improve the structure. This is natural and expected.

- **Backups are important** — Regular backups protect git history and all knowledge.

- **Never use sudo** — Claude Code cannot execute sudo commands. All package installations and system modifications requiring elevated privileges must be done by the user manually.

---

**Last updated**: 2025-12-11
