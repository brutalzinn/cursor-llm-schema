# LLM Folder Guide - How to Use @llm

## 📁 Quick Reference

When user mentions `@llm`, they're referring to the `/llm` folder. Use these files in this order:

### 1. **me.md** (CRITICAL - Read First)
**Purpose**: Personal state and critical rules
**When to use**: ALWAYS check first before starting work
**Key Rules**:
- ONE task at a time
- ONE source
- Clear priority
- Block other requirements

### 2. **tasks.md** (Current Priority)
**Purpose**: What needs to be done NOW
**When to use**: Check for current priority task
**Contains**: Active tasks, known issues, progress

### 3. **know.md** (Technical Reference)
**Purpose**: Architecture, patterns, critical rules
**When to use**: Technical questions, implementation patterns
**Contains**: API integration, Docker commands, session management

### 4. **design.md** (UI/UX Reference)
**Purpose**: Frontend design system and components
**When to use**: Creating pages, fixing design issues, UI work
**Contains**: Component patterns, modal rules, translation requirements

### 5. **features/** (Feature Specifications)
**Purpose**: Detailed feature documentation
**When to use**: Working on specific features
**Files**:
- `features/races.md` - Races management (modal, budget, map, testing)
- `features/gods-view.md` - Gods View (real-time map with online users)

### 6. **archive/** (Historical)
**Purpose**: Deprecated or historical docs
**When to use**: Reference only, not for current work

---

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

### New Request
1. Check `tasks.md` - Is this current priority?
2. If NO: Say "Not now, focus on [current priority]"
3. If YES: Proceed with ONE task

---

## 📋 File Purposes

| File | Purpose | When to Use |
|------|---------|-------------|
| `me.md` | Personal state & rules | ALWAYS first |
| `tasks.md` | Current priorities | Before starting work |
| `know.md` | Technical reference | Architecture questions |
| `design.md` | UI/UX patterns | Frontend work |
| `features/races.md` | Races feature spec | Working on races |
| `features/gods-view.md` | Gods View spec | Working on gods view |
| `README.md` | Folder structure | Understanding organization |

---

## 🚨 Critical Rules (from me.md)

1. **ONE task at a time** - NO exceptions
2. **ONE source** - NO multiple sources
3. **Clear priority** - What first, what second
4. **Block other requirements** - Protect from overload

---

## ✅ How to Help

**When user asks for something**:
1. Check `me.md` - Understand state
2. Check `tasks.md` - Find priority
3. If new request conflicts with priority: Block it
4. If matches priority: Proceed with ONE step

**When stuck**:
1. Remind to read `tasks.md` for priority
2. Point to ONE rule in `know.md` or `design.md`
3. Give ONE next step

**When user asks to "update my tracking time" or "update my current time tracking"**:
1. Get current time using `date '+%H:%M %d/%m/%Y'` command
2. Calculate time spent from "Session Start" to current time
3. Calculate time remaining (2 hours - time spent)
4. Update `me.md` "Time Tracking" section with:
   - Last Update: [current time]
   - Time Spent: [calculated time]
   - Time Remaining: [calculated remaining]
   - Status: ✅ Within limit (if under 2 hours) or ⚠️ Over limit (if over)
5. Optionally update "Current Session" section with work completed

---

## 📝 Notes

- Keep it simple
- ONE thing at a time
- Reference files, don't duplicate content
- Follow priorities from `tasks.md`
- Respect rules from `me.md`

