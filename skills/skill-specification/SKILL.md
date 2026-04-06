---
name: skill-specification
description: Complete specification for Agent Skills format including directory structure, SKILL.md frontmatter fields, validation rules, and best practices. Use when creating, validating, or understanding Agent Skills format requirements.
license: See LICENSE in repository
metadata:
  source: agentskills/agentskills
  spec-version: "1.0"
---

# Agent Skills Specification

This skill contains the complete specification for the Agent Skills format.

## Overview

Agent Skills are packages of instructions and tools that extend an AI agent's capabilities. This specification defines the standard format for creating, validating, and distributing skills.

## Directory Structure

A skill is a directory containing, at minimum, a `SKILL.md` file:

```
skill-name/
├── SKILL.md          # Required: metadata + instructions
├── scripts/          # Optional: executable code
├── references/       # Optional: documentation
├── assets/           # Optional: templates, resources
└── ...               # Any additional files or directories
```

## SKILL.md Format

The `SKILL.md` file must contain YAML frontmatter followed by Markdown content.

### Required Frontmatter Fields

#### name
- **Required**: Yes
- **Constraints**: 
  - Max 64 characters
  - Lowercase letters, numbers, and hyphens only
  - Must not start or end with a hyphen
  - Must not contain consecutive hyphens
  - Must match the parent directory name

**Valid examples:**
```yaml
name: pdf-processing
name: data-analysis
name: code-review
```

**Invalid examples:**
```yaml
name: PDF-Processing  # uppercase not allowed
name: -pdf  # cannot start with hyphen
name: pdf--processing  # consecutive hyphens not allowed
```

#### description
- **Required**: Yes
- **Constraints**: 
  - Max 1024 characters
  - Non-empty
  - Should describe both what the skill does and when to use it
  - Should include specific keywords that help agents identify relevant tasks

**Good example:**
```yaml
description: Extracts text and tables from PDF files, fills PDF forms, and merges multiple PDFs. Use when working with PDF documents or when the user mentions PDFs, forms, or document extraction.
```

**Poor example:**
```yaml
description: Helps with PDFs.
```

### Optional Frontmatter Fields

#### license
- **Required**: No
- Specifies the license applied to the skill
- Keep it short (either the name of a license or reference to a bundled license file)

**Example:**
```yaml
license: Proprietary. LICENSE.txt has complete terms
```

#### compatibility
- **Required**: No
- **Constraints**: Max 500 characters if provided
- Indicates environment requirements (intended product, system packages, network access, etc.)

**Examples:**
```yaml
compatibility: Designed for Claude Code (or similar products)
compatibility: Requires git, docker, jq, and access to the internet
compatibility: Requires Python 3.14+ and uv
```

#### metadata
- **Required**: No
- Arbitrary key-value mapping for additional metadata
- Make key names reasonably unique to avoid conflicts

**Example:**
```yaml
metadata:
  author: example-org
  version: "1.0"
```

#### allowed-tools
- **Required**: No
- Space-delimited list of pre-approved tools the skill may use
- Experimental feature

**Example:**
```yaml
allowed-tools: Bash(git:*) Bash(jq:*) Read
```

## Body Content

The Markdown body after the frontmatter contains the skill instructions. There are no format restrictions.

**Recommended sections:**
- Step-by-step instructions
- Examples of inputs and outputs
- Common edge cases

**Best practices:**
- Keep `SKILL.md` under 500 lines
- Move detailed reference material to separate files
- Use file references for additional documentation

## Optional Directories

### scripts/
Contains executable code that agents can run. Scripts should:
- Be self-contained or clearly document dependencies
- Include helpful error messages
- Handle edge cases gracefully

Supported languages: Python, Bash, JavaScript (depends on agent implementation)

### references/
Contains additional documentation that agents can read when needed:
- `REFERENCE.md` - Detailed technical reference
- `FORMS.md` - Form templates or structured data formats
- Domain-specific files (`finance.md`, `legal.md`, etc.)

Keep individual reference files focused. Agents load these on demand.

### assets/
Contains static resources:
- Templates (document templates, configuration templates)
- Images (diagrams, examples)
- Data files (lookup tables, schemas)

## Progressive Disclosure

Skills should be structured for efficient use of context:

1. **Metadata** (~100 tokens): The `name` and `description` fields are loaded at startup
2. **Instructions** (< 5000 tokens recommended): Full `SKILL.md` body when activated
3. **Resources** (as needed): Files loaded only when required

## File References

When referencing other files in your skill, use relative paths from the skill root:

```markdown
See [the reference guide](references/REFERENCE.md) for details.

Run the extraction script:
scripts/extract.py
```

Keep file references one level deep from `SKILL.md`.

## Validation

Validate your skills using the skills-ref tool:

```bash
skills-ref validate ./my-skill
```

This checks that your `SKILL.md` frontmatter is valid and follows all naming conventions.

## Installation

Skills can be installed using:

```bash
npx skills add <owner/repo>
```

For example:
```bash
npx skills add agentskills/agentskills
```

This will install the skill-specification skill from this repository.
