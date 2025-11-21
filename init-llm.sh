#!/bin/bash

# init-llm.sh - Initialize @llm folder structure in a new project
# Usage: ./init-llm.sh [project-path]
# If no path provided, creates in current directory

PROJECT_PATH="${1:-.}"

echo "🚀 Initializing @llm folder structure..."
echo "📁 Project path: $PROJECT_PATH"

# Create folder structure
mkdir -p "$PROJECT_PATH/llm/features"
mkdir -p "$PROJECT_PATH/llm/archive"

echo "✅ Created folder structure"

# Copy template files (try local first, then download from GitHub)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_BASE="https://raw.githubusercontent.com/brutalzinn/cursor-llm-schema/main"

# Function to download or copy file
download_or_copy() {
    local filename=$1
    local local_path="$SCRIPT_DIR/$filename"
    local target_path="$PROJECT_PATH/llm/$filename"
    local github_url="$REPO_BASE/$filename"
    
    if [ -f "$local_path" ]; then
        cp "$local_path" "$target_path"
        echo "✅ Copied $filename"
    else
        if command -v curl >/dev/null 2>&1; then
            curl -fsSL "$github_url" -o "$target_path" && echo "✅ Downloaded $filename" || echo "⚠️  Could not download $filename"
        elif command -v wget >/dev/null 2>&1; then
            wget -q "$github_url" -O "$target_path" && echo "✅ Downloaded $filename" || echo "⚠️  Could not download $filename"
        else
            echo "⚠️  Could not download $filename (curl or wget not found)"
        fi
    fi
}

download_or_copy "hello-world.md"
download_or_copy "GUIDE.md"
download_or_copy "README.md"

# Create template files if they don't exist
if [ ! -f "$PROJECT_PATH/llm/me.md" ]; then
    cat > "$PROJECT_PATH/llm/me.md" << 'EOF'
# About Me

**State**: [Your current state - e.g., Focused, Overloaded, etc.]

**Daily Time Limit**: [X hours]

**Time Tracking** (Updated each interaction):
- Session Start: [time]
- Last Update: [time]
- Time Spent: [X minutes]
- Time Remaining: [X minutes]
- Status: ✅ Within limit / ⚠️ Over limit

**Note**: When asked to "update my tracking time", update this section with current time, recalculate time spent/remaining, and update status.

---

## 🚨 CRITICAL STATE

- [Your limitations or concerns]

---

## 🎯 What I Need (CRITICAL)

- ✅ **ONE thing at a time** (CRITICAL)
- ✅ **Clear priority** (what first, second, third)
- ✅ **Protection from overload** (block other requirements)
- ✅ **Simple, direct communication**
- ✅ **Step-by-step instructions**

---

## 🚨 CRITICAL RULES

1. **ONE task at a time** - NO exceptions
2. **ONE source** - NO multiple sources
3. **Clear priority** - What first, what second
4. **Block other requirements** - Protect me

---

## ⏱️ Project Time Investment

**Current Session**: [What you're working on]

- Time spent today: [X hours]
- Focus: [Current focus]
- Completed: [What's done]
- Remaining: [What's left]

---

*For rules, see `know.md`. For current work, see `tasks.md`.*
EOF
    echo "✅ Created me.md template"
fi

if [ ! -f "$PROJECT_PATH/llm/tasks.md" ]; then
    cat > "$PROJECT_PATH/llm/tasks.md" << 'EOF'
# Current Tasks & Status

## ⏱️ TIME BUDGET: [X] HOURS ONLY

## 🚨 Known Issues

- [Issue 1]: Description
- [Issue 2]: Description

## 🎯 Active Tasks (Priority Order)

### 1. Task Name (Time estimate - Priority)
- [ ] Subtask 1
- [ ] Subtask 2

### 2. Next Task (Time estimate)
- [ ] Subtask 1

## ✅ Completed Tasks

- Task 1 ✅
- Task 2 ✅

## 📊 Progress

- **Total**: X tasks
- **Completed**: Y tasks
- **In Progress**: Z tasks
- **Remaining**: W tasks
EOF
    echo "✅ Created tasks.md template"
fi

if [ ! -f "$PROJECT_PATH/llm/know.md" ]; then
    cat > "$PROJECT_PATH/llm/know.md" << 'EOF'
# Technical Knowledge Base

## 🏗️ Architecture

### Project Structure
- Frontend: [Framework/tech]
- Backend: [Framework/tech]
- Database: [Type]
- External APIs: [List]

### Key Principles
- [Principle 1]: Description
- [Principle 2]: Description

---

## 🔧 Development Patterns

### API Integration
- Use [ServiceName] for all API calls
- All endpoints must include [prefix]
- Error handling pattern: [description]

### Common Commands
```bash
# Add your common commands here
```

---

## 🚨 Common Issues & Solutions

### Issue 1
**Problem**: [Description]
**Solution**: [Fix]

---

## 📋 Code Standards

- [Standard 1]
- [Standard 2]
EOF
    echo "✅ Created know.md template"
fi

if [ ! -f "$PROJECT_PATH/llm/design.md" ]; then
    cat > "$PROJECT_PATH/llm/design.md" << 'EOF'
# Design System & UI Patterns

## 🎨 Design System Rules

### Component Usage
- **Component Name**: Description and usage
- **Component Name**: Description and usage

### Modal Patterns
- Standardized modal schema
- Button positioning rules
- Auto-close behavior

### Translation Requirements
- ALL text must use translation system
- Format: `{{ __('Text') }}`
- Translation file: `lang/[locale].json`

---

## 📱 Mobile-First Design

### Responsive Breakpoints
- **Mobile** (< 768px): [Description]
- **Tablet** (768px - 991px): [Description]
- **Desktop** (≥ 992px): [Description]

### Touch Targets
- Minimum 48px height on mobile
- Adequate spacing for touch

---

## 🔄 Event Handling

- Use [framework] event delegation
- NO onclick handlers
- Pattern: [example]
EOF
    echo "✅ Created design.md template"
fi

echo ""
echo "✨ @llm folder structure initialized!"
echo ""
echo "📝 Next steps:"
echo "   1. Customize llm/me.md with your personal state"
echo "   2. Add tasks to llm/tasks.md"
echo "   3. Document architecture in llm/know.md"
echo "   4. Add design patterns to llm/design.md (if applicable)"
echo "   5. Reference llm/hello-world.md for setup guide"
echo ""
echo "🎯 Ready to use with AI assistants!"

