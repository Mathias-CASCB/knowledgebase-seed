# Projects Index

Central index of all projects in `project-repos/`. Update this file when:
- Starting a new project
- Changing a project's status
- Archiving a project

## Active Projects

### Example Project Alpha
- **Location**: `project-repos/project-alpha/`
- **Status**: Active Development
- **Started**: 2025-12-11
- **Description**: Example project demonstrating the knowledgebase structure
- **Metadata**: [project-alpha-meta.md](projects-meta/project-alpha-meta.md)

### Example Project Beta
- **Location**: `project-repos/project-beta/`
- **Status**: Planning
- **Started**: 2025-12-11
- **Description**: Another example project showing how to organize
- **Metadata**: [project-beta-meta.md](projects-meta/project-beta-meta.md)

## Paused Projects

_No paused projects currently_

## Archived Projects

_No archived projects currently_

## Collaborator Projects

_Projects where you're collaborating with others_

---

## How to Add a New Project

1. Create the project repo:
   ```bash
   cd project-repos
   mkdir my-new-project
   cd my-new-project
   git init
   ```

2. Create project metadata:
   ```bash
   cd ../../kb-monorepo/projects-meta
   # Create my-new-project-meta.md
   ```

3. Update this index file:
   - Add entry under "Active Projects"
   - Include: location, status, started date, description, metadata link

## Project Status Definitions

- **Active Development** - Currently working on it
- **Planning** - In planning phase, not yet started
- **Paused** - On hold, may resume later
- **Archived** - Completed or abandoned

---

**Last updated**: 2025-12-11
