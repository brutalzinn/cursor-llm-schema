# Hello World - Setting Up Your @llm Folder

This guide explains how to create and structure your own `@llm` folder for AI-assisted development. The `@llm` folder is a knowledge base that helps AI assistants understand your project context, priorities, and working style.

---

## 📁 Folder Structure

Create a folder named `llm` in your project root. Here's the recommended structure:

```
your-project/
├── llm/
│   ├── me.md              # Your personal state and critical rules
│   ├── tasks.md           # Current priorities and active tasks
│   ├── GUIDE.md           # How to use the @llm folder
│   ├── know.md            # Technical knowledge and architecture
│   ├── design.md          # UI/UX patterns and design system
│   ├── README.md          # Overview of the folder structure
│   ├── hello-world.md     # This file - setup guide
│   ├── features/          # Feature-specific documentation
│   │   ├── feature-name.md
│   │   └── ...
│   └── archive/           # Historical/deprecated docs
│       └── ...
```

---

## 📝 Core Files

### 1. `me.md` - Personal State & Rules

**Purpose**: Tell the AI about your working style, limitations, and critical rules.

**What to include**:
- Your current state (overloaded, focused, etc.)
- Time limits and tracking
- Critical rules (ONE task at a time, etc.)
- What you need from the AI
- What you can/cannot do

**Example structure**:
```markdown
# About Me

**State**: [Your current state]
**Daily Time Limit**: [X hours]

**Time Tracking**:
- Session Start: [time]
- Last Update: [time]
- Time Spent: [X minutes]
- Time Remaining: [X minutes]
- Status: ✅ Within limit / ⚠️ Over limit

## 🚨 CRITICAL STATE
- [Your limitations or concerns]

## 🎯 What I Need (CRITICAL)
- ✅ ONE thing at a time
- ✅ Clear priority
- ✅ Protection from overload

## 🚨 CRITICAL RULES
1. ONE task at a time - NO exceptions
2. [Other critical rules]

## ⏱️ Project Time Investment
**Current Session**: [What you're working on]
- Time spent today: [X hours]
- Focus: [Current focus]
- Completed: [What's done]
- Remaining: [What's left]
```

---

### 2. `tasks.md` - Current Priorities

**Purpose**: Define what needs to be done NOW, in priority order.

**What to include**:
- Time budget for the day
- Known issues blocking work
- Active tasks in priority order
- Completed items
- Progress tracking

**Example structure**:
```markdown
# Current Tasks & Status

## ⏱️ TIME BUDGET: [X] HOURS ONLY

## 🚨 Known Issues
- [Issue 1]: Description
- [Issue 2]: Description

## 🎯 Active Tasks (Priority Order)

### 1. Task Name (Time estimate - Priority)
- [ ] Subtask 1
- [ ] Subtask 2
- [x] Completed subtask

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
```

---

### 3. `GUIDE.md` - How to Use @llm

**Purpose**: Instructions for the AI on how to use your @llm folder.

**What to include**:
- Quick reference to all files
- Workflow for starting work
- When to use each file
- Common tasks and how to handle them

**Example structure**:
```markdown
# LLM Folder Guide - How to Use @llm

## 📁 Quick Reference

When user mentions `@llm`, they're referring to the `/llm` folder. Use these files in this order:

### 1. **me.md** (CRITICAL - Read First)
**Purpose**: Personal state and critical rules
**When to use**: ALWAYS check first before starting work

### 2. **tasks.md** (Current Priority)
**Purpose**: What needs to be done NOW
**When to use**: Check for current priority task

### 3. **know.md** (Technical Reference)
**Purpose**: Architecture, patterns, critical rules
**When to use**: Technical questions, implementation patterns

## 🎯 Workflow

### Starting Work
1. Read `me.md` - Understand critical rules
2. Read `tasks.md` - Find ONE current priority
3. Block everything else
4. Focus on ONE task

### During Work
- **UI/Design**: Reference `design.md`
- **Technical**: Reference `know.md`
- **Feature-specific**: Reference `features/{feature-name}.md`

## ✅ How to Help

**When user asks for something**:
1. Check `me.md` - Understand state
2. Check `tasks.md` - Find priority
3. If new request conflicts with priority: Block it
4. If matches priority: Proceed with ONE step

**When user asks to "update my tracking time"**:
1. Get current time
2. Calculate time spent from "Session Start"
3. Update `me.md` "Time Tracking" section
4. Update status (Within limit / Over limit)
```

---

### 4. `know.md` - Technical Knowledge

**Purpose**: Document your project's architecture, patterns, and technical decisions.

**What to include**:
- Project architecture
- Development patterns
- API integration details
- Docker/container setup
- Common commands
- Troubleshooting guides

**Example structure**:
```markdown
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

## 🔧 Development Patterns

### API Integration
- Use [ServiceName] for all API calls
- All endpoints must include [prefix]
- Error handling pattern: [description]

### Docker Commands
```bash
# Always use Docker for commands
docker-compose exec app [command]
```

## 🚨 Common Issues & Solutions

### Issue 1
**Problem**: [Description]
**Solution**: [Fix]

## 📋 Code Standards
- [Standard 1]
- [Standard 2]
```

---

### 5. `design.md` - UI/UX Patterns

**Purpose**: Document your design system, component patterns, and UI rules.

**What to include**:
- Design system rules
- Component patterns
- Modal schemas
- Form patterns
- Translation requirements
- Mobile-first rules

**Example structure**:
```markdown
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
- Translation file: `lang/pt-br.json`

## 📱 Mobile-First Design
- Breakpoints: [list]
- Touch targets: Minimum 48px
- Responsive patterns: [description]

## 🔄 Event Handling
- Use jQuery event delegation
- NO onclick handlers
- Pattern: [example]
```

---

### 6. `features/` - Feature Documentation

**Purpose**: Detailed specifications for specific features.

**Structure**: One file per feature (e.g., `features/races.md`, `features/users.md`)

**What to include**:
- Feature overview
- Modal/form specifications
- API endpoints
- Testing procedures
- Known issues
- Completed fixes

**Example structure**:
```markdown
# Feature Name

## Overview
[Feature description]

## Modal Specification
### Structure
1. Section 1: [Description]
2. Section 2: [Description]

## API Endpoints
- `GET /api/endpoint` - [Description]
- `POST /api/endpoint` - [Description]

## Testing Guide
### Step-by-Step Testing
1. Step 1
2. Step 2

## ✅ Completed Fixes
- ✅ Fix 1
- ✅ Fix 2
```

---

## 🚀 Setup Steps

### Step 1: Create the Folder
```bash
mkdir llm
cd llm
```

### Step 2: Create Core Files
Create these files in order:
1. `me.md` - Start with your personal state
2. `tasks.md` - Define your current priorities
3. `GUIDE.md` - Document how to use the folder
4. `know.md` - Add technical knowledge as needed
5. `design.md` - Add design patterns as needed
6. `README.md` - Overview of the structure

### Step 3: Create Subfolders
```bash
mkdir features
mkdir archive
```

### Step 4: Add Feature Documentation
Create feature files in `features/` as you work on them.

### Step 5: Reference in Your Work
When working with AI assistants, mention `@llm` to reference this folder.

---

## 💡 Best Practices

### 1. Keep It Updated
- Update `me.md` time tracking regularly
- Update `tasks.md` as priorities change
- Document fixes in feature files

### 2. Be Specific
- Use clear, actionable task descriptions
- Include time estimates
- Document known issues clearly

### 3. One Source of Truth
- Don't duplicate information
- Reference files instead of copying
- Keep each file focused on its purpose

### 4. Prioritize
- Always have ONE current priority
- Block other requirements when needed
- Update priorities as work progresses

### 5. Document Patterns
- Add patterns to `know.md` as you discover them
- Document design patterns in `design.md`
- Keep feature docs in `features/`

---

## 📋 Quick Checklist

When setting up your @llm folder:

- [ ] Create `llm/` folder
- [ ] Create `me.md` with your state and rules
- [ ] Create `tasks.md` with current priorities
- [ ] Create `GUIDE.md` with usage instructions
- [ ] Create `know.md` with technical knowledge
- [ ] Create `design.md` with UI patterns (if applicable)
- [ ] Create `features/` folder
- [ ] Create `archive/` folder
- [ ] Create `README.md` overview
- [ ] Test by asking AI to read `@llm`

---

## 🎯 Example Workflow

1. **Start of Day**:
   - Update `me.md` time tracking
   - Review `tasks.md` priorities
   - Set ONE focus for the day

2. **During Work**:
   - Reference `know.md` for technical questions
   - Reference `design.md` for UI work
   - Reference `features/{name}.md` for feature work

3. **End of Day**:
   - Update `me.md` with time spent
   - Update `tasks.md` with progress
   - Document fixes in feature files

---

## 🔗 Integration with AI Assistants

When working with AI assistants (like Cursor, GitHub Copilot, etc.):

1. **Mention `@llm`** to reference the folder
2. **AI will read** the relevant files based on context
3. **AI will follow** the rules and priorities you've defined
4. **AI will respect** your time limits and working style

---

## 📚 Additional Resources

- See `README.md` for folder structure overview
- See `GUIDE.md` for detailed usage instructions
- See `me.md` for personal state and rules
- See `tasks.md` for current priorities

---

## ✅ Success Criteria

Your @llm folder is set up correctly when:

- ✅ AI understands your working style from `me.md`
- ✅ AI knows current priorities from `tasks.md`
- ✅ AI can find technical info in `know.md`
- ✅ AI follows your design patterns from `design.md`
- ✅ AI respects your time limits and rules
- ✅ AI blocks conflicting requests automatically

---

**Happy coding! 🚀**

---

## 🔄 Using This Structure in Other Projects

### Quick Setup for New Projects

You can reuse this `@llm` folder structure in any project. Here's how:

#### Option 1: Copy the Entire Folder

```bash
# From your current project
cp -r llm /path/to/new-project/

# Then customize the files for the new project
cd /path/to/new-project/llm
# Edit me.md, tasks.md, know.md, design.md with new project info
```

#### Option 2: Copy Template Files

```bash
# Copy only the structure and templates
mkdir -p /path/to/new-project/llm/{features,archive}
cp llm/hello-world.md /path/to/new-project/llm/
cp llm/GUIDE.md /path/to/new-project/llm/
cp llm/README.md /path/to/new-project/llm/

# Create new project-specific files
touch /path/to/new-project/llm/me.md
touch /path/to/new-project/llm/tasks.md
touch /path/to/new-project/llm/know.md
touch /path/to/new-project/llm/design.md
```

#### Option 3: Initialize from Scratch

Use this structure as a template:

1. **Create the folder structure**:
   ```bash
   mkdir -p llm/features llm/archive
   ```

2. **Copy template files**:
   - Copy `hello-world.md` as reference
   - Copy `GUIDE.md` as-is (it's generic)
   - Copy `README.md` as-is (it's generic)

3. **Create project-specific files**:
   - `me.md` - Your personal state (customize for each project)
   - `tasks.md` - Project tasks (starts empty)
   - `know.md` - Project technical knowledge (build as you go)
   - `design.md` - Project design system (if applicable)

### Customization Checklist

When setting up `@llm` for a new project:

**Files to Customize**:
- [ ] `me.md` - Update with project-specific time limits and rules
- [ ] `tasks.md` - Add project-specific tasks and priorities
- [ ] `know.md` - Document project architecture and patterns
- [ ] `design.md` - Document project design system (if applicable)
- [ ] `features/` - Add feature docs as you work on them

**Files to Keep As-Is**:
- ✅ `hello-world.md` - Setup guide (reference only)
- ✅ `GUIDE.md` - Usage instructions (generic, works for all projects)
- ✅ `README.md` - Structure overview (generic)

### Project-Specific Customization

#### For Different Project Types

**Web Application**:
- Keep `design.md` (UI patterns)
- Keep `know.md` (backend/frontend architecture)
- Add API documentation to `know.md`

**Backend Service**:
- Skip or simplify `design.md` (no UI)
- Focus on `know.md` (API, database, services)
- Add service architecture to `know.md`

**Mobile App**:
- Update `design.md` with mobile patterns
- Add mobile-specific patterns to `know.md`
- Document mobile architecture in `know.md`

**Library/Package**:
- Skip `design.md` (no UI)
- Focus on `know.md` (API, usage patterns)
- Document API in `know.md`

### Multi-Project Workflow

If you work on multiple projects:

1. **Each project has its own `@llm` folder**
   - Project A: `/project-a/llm/`
   - Project B: `/project-b/llm/`

2. **Share common patterns**:
   - Copy `GUIDE.md` to all projects (it's generic)
   - Copy `hello-world.md` as reference
   - Customize `me.md`, `tasks.md`, `know.md` per project

3. **Keep `me.md` consistent**:
   - Your personal rules stay the same
   - Only project-specific context changes
   - Time tracking is per-project

### Template Files

You can create a template repository with:

```
llm-template/
├── hello-world.md      # Setup guide
├── GUIDE.md            # Usage instructions
├── README.md           # Structure overview
├── me.md.template      # Template with placeholders
├── tasks.md.template   # Template with placeholders
├── know.md.template    # Template with placeholders
└── design.md.template  # Template with placeholders
```

Then copy and customize for each new project.

### Version Control

**Recommended**: Commit `@llm` folder to your repository

**Benefits**:
- Team members can use the same structure
- AI assistants have context in any environment
- Documentation stays with the code
- Easy to share knowledge base

**What to Commit**:
- ✅ All `.md` files
- ✅ `features/` folder
- ✅ `archive/` folder (if needed)

**What to Ignore** (optional):
- Personal time tracking in `me.md` (if too personal)
- Or use `.gitignore` to exclude specific sections

### Sharing with Team

If working in a team:

1. **Shared Knowledge**:
   - `know.md` - Team technical knowledge
   - `design.md` - Team design system
   - `features/` - Team feature docs

2. **Personal Sections**:
   - `me.md` - Personal state (each team member can have their own)
   - `tasks.md` - Can be shared or personal

3. **Best Practice**:
   - Keep shared knowledge in `know.md` and `design.md`
   - Personal tracking in `me.md` (can be gitignored)
   - Team tasks in `tasks.md` (shared)

---

## 🎯 Quick Start for New Project

### Option A: Use the Initialization Script (Recommended)

```bash
# Copy the init script to your new project
cp /path/to/this/llm/init-llm.sh /path/to/new-project/

# Run it
cd /path/to/new-project
./init-llm.sh

# Or specify a path
./init-llm.sh /path/to/new-project
```

The script will:
- ✅ Create folder structure (`llm/features`, `llm/archive`)
- ✅ Copy template files (`hello-world.md`, `GUIDE.md`, `README.md`)
- ✅ Create template files (`me.md`, `tasks.md`, `know.md`, `design.md`)

### Option B: Manual Setup

```bash
# 1. Create structure
mkdir -p llm/features llm/archive

# 2. Copy templates
cp /path/to/template/llm/hello-world.md llm/
cp /path/to/template/llm/GUIDE.md llm/
cp /path/to/template/llm/README.md llm/

# 3. Create project files
cat > llm/me.md << 'EOF'
# About Me
[Your personal state and rules]
EOF

cat > llm/tasks.md << 'EOF'
# Current Tasks & Status
[Your current priorities]
EOF

# 4. Start documenting
# Add to know.md as you discover patterns
# Add to design.md as you build UI
# Add to features/ as you work on features
```

### Option C: Copy Entire Folder

```bash
# Copy the entire llm folder
cp -r /path/to/this/llm /path/to/new-project/

# Then customize for the new project
cd /path/to/new-project/llm
# Edit me.md, tasks.md, know.md, design.md
```

---

## 📦 Creating a Template Repository

You can create a reusable template:

```bash
# Create template directory
mkdir llm-template
cd llm-template

# Copy essential files
cp ../llm/hello-world.md .
cp ../llm/GUIDE.md .
cp ../llm/README.md .
cp ../llm/init-llm.sh .

# Create .gitignore (optional)
echo "*.sh" > .gitignore  # Or keep the script

# Initialize git (optional)
git init
git add .
git commit -m "Initial @llm template"
```

Then use this template for all new projects!

---

**Now you're ready to use this structure in any project! 🎉**

