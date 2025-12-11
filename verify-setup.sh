#!/bin/bash
# Verification script for knowledgebase structure

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Verifying Knowledgebase structure..."
echo

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

check_passed=0
check_failed=0

# Function to check if directory exists
check_dir() {
    if [ -d "$1" ]; then
        echo -e "${GREEN}✓${NC} Directory exists: $1"
        ((check_passed++))
        return 0
    else
        echo -e "${RED}✗${NC} Directory missing: $1"
        ((check_failed++))
        return 1
    fi
}

# Function to check if file exists
check_file() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✓${NC} File exists: $1"
        ((check_passed++))
        return 0
    else
        echo -e "${RED}✗${NC} File missing: $1"
        ((check_failed++))
        return 1
    fi
}

# Function to check if directory is a git repo
check_git_repo() {
    if [ -d "$1/.git" ]; then
        echo -e "${GREEN}✓${NC} Git repo initialized: $1"
        ((check_passed++))
        return 0
    else
        echo -e "${YELLOW}⚠${NC} Not a git repo (run 'git init' in $1): $1"
        ((check_failed++))
        return 1
    fi
}

echo "Checking parent directory structure..."
check_dir "inbox"
check_dir "inbox/raw-artifacts"
check_dir "inbox/raw-notes"
check_dir "inbox/DailyNotes"
check_dir "inbox/Hubs"
check_dir "inbox/Files"
check_dir "temp"
check_dir "kb-monorepo"
check_dir "project-repos"
echo

echo "Checking documentation files..."
check_file "README.md"
check_file "CLAUDE.md"
check_file "SETUP.md"
check_file "OBSIDIAN-INTEGRATION.md"
check_file "inbox/README.md"
echo

echo "Checking kb-monorepo structure..."
check_dir "kb-monorepo/knowledge"
check_dir "kb-monorepo/artifacts"
check_dir "kb-monorepo/contacts"
check_dir "kb-monorepo/references"
check_dir "kb-monorepo/projects-meta"
check_dir "kb-monorepo/daily-notes"
echo

echo "Checking kb-monorepo documentation..."
check_file "kb-monorepo/README.md"
check_file "kb-monorepo/FRONTMATTER-TEMPLATE.md"
check_file "kb-monorepo/projects-index.md"
check_file "kb-monorepo/TAGS-INDEX.md"
check_file "kb-monorepo/daily-notes/README.md"
check_file "kb-monorepo/daily-notes/processing-log.md"
echo

echo "Checking example files..."
check_dir "kb-monorepo/knowledge/example-topic"
check_file "kb-monorepo/knowledge/example-topic/README.md"
check_file "kb-monorepo/knowledge/example-topic/example-pattern.md"
check_file "kb-monorepo/projects-meta/example-project-meta.md"
check_file "kb-monorepo/contacts/example-contact.md"
check_file "kb-monorepo/references/example-references.md"
echo

echo "Checking git repositories..."
check_git_repo "."
check_git_repo "kb-monorepo"
echo

echo "================================"
echo "Verification Summary"
echo "================================"
echo -e "${GREEN}Passed: $check_passed${NC}"
echo -e "${RED}Failed: $check_failed${NC}"
echo

if [ $check_failed -eq 0 ]; then
    echo -e "${GREEN}✓ All checks passed!${NC}"
    echo
    echo "Your knowledgebase structure is ready to use."
    echo
    echo "Next steps:"
    echo "1. Initialize git repos if not done:"
    echo "   git init && git add . && git commit -m 'Initialize knowledgebase'"
    echo "   cd kb-monorepo && git init && git add . && git commit -m 'Initialize kb-monorepo'"
    echo
    echo "2. Start using the inbox or add content directly to kb-monorepo"
    echo "3. Ask Claude: 'Help me organize inbox/' when ready"
    exit 0
else
    echo -e "${RED}✗ Some checks failed${NC}"
    echo
    echo "Please review the failures above and fix any missing directories or files."
    exit 1
fi
