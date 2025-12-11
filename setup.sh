#!/bin/bash
# Setup script for initializing knowledgebase git repositories

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Knowledgebase Setup"
echo "==================="
echo

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Initialize parent git repo
if [ ! -d ".git" ]; then
    echo -e "${GREEN}Initializing parent git repository...${NC}"
    git init
    git add .
    git commit -m "Initialize knowledgebase structure"
    echo -e "${GREEN}✓ Parent repo initialized${NC}"
else
    echo -e "${YELLOW}Parent git repo already exists${NC}"
fi
echo

# Initialize kb-monorepo git repo
if [ ! -d "kb-monorepo/.git" ]; then
    echo -e "${GREEN}Initializing kb-monorepo git repository...${NC}"
    cd kb-monorepo
    git init
    git add .
    git commit -m "Initialize knowledge base structure"
    cd ..
    echo -e "${GREEN}✓ KB-monorepo initialized${NC}"
else
    echo -e "${YELLOW}KB-monorepo git repo already exists${NC}"
fi
echo

# Create .gitignore for temp folder
if [ ! -f ".gitignore" ]; then
    echo -e "${GREEN}Creating .gitignore...${NC}"
    cat > .gitignore << 'EOF'
# Temporary files
temp/

# OS files
.DS_Store
Thumbs.db

# Editor files
.vscode/
.idea/
*.swp
*.swo
*~
EOF
    git add .gitignore
    git commit -m "Add .gitignore"
    echo -e "${GREEN}✓ .gitignore created${NC}"
fi
echo

echo "================================"
echo -e "${GREEN}Setup Complete!${NC}"
echo "================================"
echo

echo "Your knowledgebase is ready to use."
echo
echo "Next steps:"
echo "1. Start adding content to inbox/ or kb-monorepo/"
echo "2. Create your first project:"
echo "   mkdir -p project-repos/my-project"
echo "   cd project-repos/my-project && git init"
echo "3. Ask Claude: 'Help me organize inbox/' when ready"
echo
echo "Run './verify-setup.sh' to verify the structure anytime."
echo
