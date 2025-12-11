# KB-Monorepo - Knowledge Base Repository

This is the central knowledge repository for all your projects. It contains organized knowledge, artifacts, and project metadata.

## Structure

```
kb-monorepo/
├── daily-notes/              # Daily captures from Obsidian vault
│   ├── YYYY-MM/              # Organized by month
│   ├── README.md             # Processing workflow
│   └── processing-log.md     # Track what's been processed
│
├── knowledge/                 # Reusable patterns by topic
│   ├── domain1/              # e.g., python, linux, etc.
│   │   ├── README.md         # Topic overview
│   │   └── subtopic/         # Subtopic files
│   └── domain2/
│
├── artifacts/                 # Non-code files
│   ├── papers/               # Academic papers, PDFs
│   ├── hand-drawn/           # Sketches, diagrams
│   ├── project-files/        # Collaborator files
│   ├── manuals/              # Product manuals
│   ├── vendor-support/       # Support conversations
│   ├── infrastructure/       # Configs, templates
│   └── templates/            # Reusable templates
│
├── contacts/                  # People and collaborators
│   └── person-name.md        # One file per contact
│
├── references/                # External resource links
│   └── category/             # Organized by category
│
├── projects-meta/             # Metadata for each project
│   └── project-name-meta.md  # One file per project
│
├── projects-index.md          # Central index of all projects
├── TAGS-INDEX.md             # Central tag index
├── FRONTMATTER-TEMPLATE.md   # Frontmatter template
└── README.md                  # This file
```

## Key Directories

### knowledge/

Reusable patterns, lessons, and domain knowledge organized by topic.

**Structure:**
- One folder per domain (e.g., `python/`, `linux/`, `databases/`)
- Each domain has subtopics as needed
- Every domain folder has a `README.md`
- All markdown files have frontmatter

**Example:**
```
knowledge/
├── python/
│   ├── README.md
│   ├── testing-patterns.md
│   ├── error-handling.md
│   └── async/
│       ├── README.md
│       └── patterns.md
└── linux/
    ├── README.md
    ├── networking.md
    └── systemd.md
```

### artifacts/

Non-code files organized by type/source.

**Categories:**
- `papers/` - Academic papers, research PDFs
- `hand-drawn/` - Sketches, visual notes, diagrams
- `project-files/` - Collaborator files (organized by person)
- `manuals/` - Product manuals, datasheets
- `vendor-support/` - Support conversations, email chains
- `infrastructure/` - Server configs, deployment templates
- `templates/` - Reusable templates

**Example:**
```
artifacts/
├── papers/
│   └── machine-learning-paper.pdf
├── hand-drawn/
│   └── architecture-sketch.jpg
└── manuals/
    └── product-datasheet.pdf
```

### contacts/

People and collaborators you work with.

**Format:**
- One markdown file per person
- Filename: `firstname-lastname.md`
- Include: role, organization, collaboration history
- Link to related projects and artifacts

**Example:**
```
contacts/
├── jane-doe.md
└── john-smith.md
```

### references/

External resource links, bookmarks, and references.

**Format:**
- Organized by category
- Brief descriptions of what's at each link
- Links to tools, documentation, services

**Example:**
```
references/
├── tools.md
├── documentation.md
└── services.md
```

### projects-meta/

Metadata about each project in `project-repos/`.

**Format:**
- One markdown file per project
- Filename: `project-name-meta.md`
- Include: status, decisions, lessons, links
- Must have frontmatter

**Example:**
```
projects-meta/
├── project-alpha-meta.md
└── project-beta-meta.md
```

### daily-notes/

Daily captures from Obsidian vault (optional).

**Structure:**
- Organized by month: `YYYY-MM/`
- Staging area for unstructured daily input
- Processed into organized knowledge topics
- See `daily-notes/README.md` for workflow

## Working Guidelines

### Frontmatter Required

All markdown files in kb-monorepo MUST have frontmatter. See `FRONTMATTER-TEMPLATE.md` for details.

**Minimum frontmatter:**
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

### Tag Management

Consult `TAGS-INDEX.md` before creating new tags:
- Use existing tags when possible
- Follow naming conventions (lowercase, hyphens)
- Avoid duplicate tags
- Use 2-3 tags per file

### Linking

Use markdown links to connect:
- Projects → knowledge topics
- Projects → artifacts
- Knowledge → related knowledge
- Contacts → projects and artifacts

**Example:**
```markdown
## Related Knowledge
- [Python Testing Patterns](../knowledge/python/testing-patterns.md)
- [CI/CD Setup](../knowledge/devops/ci-cd.md)

## Related Artifacts
- [Architecture Diagram](../artifacts/hand-drawn/architecture-v1.jpg)
- [API Documentation](../artifacts/manuals/api-docs.pdf)
```

### Organizing

- **Keep it simple** - Start with basic structure
- **Let it evolve** - Add complexity as needed
- **Link generously** - Connect related content
- **Update regularly** - Add lessons as you learn
- **Use clear names** - Self-documenting is best

## Common Tasks

### Add New Knowledge Topic

```bash
cd kb-monorepo/knowledge
mkdir new-topic
cat > new-topic/README.md << 'EOF'
---
title: "New Topic Overview"
tags:
  - new-topic
  - reference
created: 2025-12-11
updated: 2025-12-11
status: active
---

# New Topic

## Overview
[Description]

## Contents
- [Article 1](article1.md)
- [Article 2](article2.md)
EOF
```

### Add New Artifact

```bash
cd kb-monorepo/artifacts
mkdir -p category-name
cp ~/path/to/file.pdf category-name/
```

### Add New Contact

```bash
cd kb-monorepo/contacts
cat > jane-doe.md << 'EOF'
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

## Role
Senior Engineer at Company X

## Collaboration
- Worked together on Project Alpha
- Expertise in machine learning

## Related Projects
- [Project Alpha](../projects-meta/project-alpha-meta.md)
EOF
```

### Add New Project Metadata

```bash
cd kb-monorepo/projects-meta
cat > my-project-meta.md << 'EOF'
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

## Description
[What this project does]

## Related Knowledge
- [Knowledge Topic](../knowledge/domain/topic.md)

## Related Artifacts
- [Document](../artifacts/papers/doc.pdf)

## Decisions
[Key technical decisions and why]

## Lessons Learned
[What you figured out]
EOF

# Don't forget to update projects-index.md!
```

## Committing Changes

```bash
cd kb-monorepo
git add .
git commit -m "Add new knowledge/artifacts/metadata"
git push
```

**Important:** KB-monorepo is a separate git repo from project repos. Commit it independently.

---

**Last updated**: 2025-12-11
