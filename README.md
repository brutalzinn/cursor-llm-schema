# Cursor LLM Schema Template

A reusable template for setting up the `@llm` folder structure in any project. This template helps AI assistants understand your project context, priorities, and working style.

## 📦 What's Included

- **`hello-world.md`** - Complete setup guide explaining how to create and use the @llm folder structure
- **`init-llm.sh`** - Automated initialization script to set up the structure in new projects
- **`GUIDE.md`** - Instructions for AI assistants on how to use the @llm folder
- **`README.md`** - Overview of the folder structure (this file)

## 🚀 Quick Start

### One-Line Setup (Recommended)

The fastest way to set up the `@llm` folder structure in your project is to download and run `init-llm.sh` directly using curl:

```bash
# Navigate to your project directory
cd /path/to/your/project

# Download and run init-llm.sh in one command
curl -fsSL https://raw.githubusercontent.com/brutalzinn/cursor-llm-schema/main/init-llm.sh | bash
```

That's it! The script will automatically:
- ✅ Create `llm/` folder structure
- ✅ Download and copy template files from GitHub
- ✅ Create template files with placeholders
- ✅ Set everything up ready to use

### Alternative: Clone Repository

If you prefer to clone the repository:

```bash
# Clone this repository
git clone https://github.com/brutalzinn/cursor-llm-schema.git cursor-llm-schema

# Run the script from the cloned repo in your project directory
cd /path/to/your/project
bash /path/to/cursor-llm-schema/init-llm.sh
```

### Manual Setup

1. Copy `hello-world.md` to your project's `llm/` folder
2. Follow the instructions in `hello-world.md`
3. Customize the files for your project

## 📁 Structure Created

```
your-project/
└── llm/
    ├── me.md              # Personal state and rules
    ├── tasks.md           # Current priorities
    ├── GUIDE.md           # Usage instructions
    ├── know.md            # Technical knowledge
    ├── design.md          # UI/UX patterns
    ├── README.md          # Structure overview
    ├── hello-world.md     # Setup guide
    ├── features/          # Feature docs
    └── archive/           # Historical docs
```

## 📚 Documentation

- **`hello-world.md`** - Complete guide with examples and best practices
- **`GUIDE.md`** - Instructions for AI assistants
- **`init-llm.sh`** - Automated setup script

## 🎯 Purpose

The `@llm` folder helps AI assistants:
- Understand your working style and limitations
- Know current priorities and tasks
- Follow your project's architecture and patterns
- Respect your time limits and rules
- Block conflicting requests automatically

## 💡 Usage

1. **Initialize** in your project using `init-llm.sh`
2. **Customize** `me.md`, `tasks.md`, `know.md`, `design.md` for your project
3. **Reference** `@llm` when working with AI assistants
4. **Update** files as your project evolves

## 🔄 Reusing Across Projects

Use this repository to quickly set up the `@llm` folder structure in **any project**:

- **Quick setup**: Use the one-line curl command to download and run `init-llm.sh` directly from GitHub
- **No cloning needed**: The script automatically downloads all template files using GitHub raw URLs
- **Ready to use**: Everything is set up automatically - just customize the files for your project
- Each project gets its own `llm/` folder
- Share `GUIDE.md` and `hello-world.md` (they're generic)
- Customize project-specific files (`me.md`, `tasks.md`, `know.md`, `design.md`) per project

## 📝 License

Use freely in any project. This is a template structure, not code.

---

**Happy coding with AI assistants! 🚀**
