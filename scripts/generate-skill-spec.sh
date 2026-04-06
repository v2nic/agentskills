#!/bin/bash
# Generate skills/skill-specification/SKILL.md from docs/specification.mdx
# This script transforms the specification documentation into a valid SKILL.md format

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
SPEC_FILE="$ROOT_DIR/docs/specification.mdx"
OUTPUT_DIR="$ROOT_DIR/skills/skill-specification"
OUTPUT_FILE="$OUTPUT_DIR/SKILL.md"

# Check if specification file exists
if [ ! -f "$SPEC_FILE" ]; then
    echo "Error: $SPEC_FILE not found"
    exit 1
fi

# Create output directory
mkdir -p "$OUTPUT_DIR"

# Extract body content (everything after the frontmatter)
# The frontmatter ends with the second '---'
extract_body() {
    local content="$1"
    # Skip the first line (---), then skip until we find the closing ---
    echo "$content" | awk '
    BEGIN { in_frontmatter = 1; skip_first = 1 }
    {
        if (skip_first) {
            skip_first = 0
            next
        }
        if (in_frontmatter && /^---$/) {
            in_frontmatter = 0
            next
        }
        if (!in_frontmatter) {
            print
        }
    }'
}

# Read the specification file
SPEC_CONTENT=$(cat "$SPEC_FILE")

# Extract the body (remove frontmatter)
BODY=$(extract_body "$SPEC_CONTENT")

# Generate the SKILL.md file
cat > "$OUTPUT_FILE" << 'HEADER'
---
name: skill-specification
description: Complete specification for Agent Skills format including directory structure, SKILL.md frontmatter fields, validation rules, and best practices. Use when creating, validating, or understanding Agent Skills format requirements.
license: See LICENSE in repository
metadata:
  source: agentskills/agentskills
  spec-version: "1.0"
---

# Agent Skills Specification

This skill contains the complete specification for the Agent Skills format, automatically generated from `docs/specification.mdx`.

HEADER

# Append the body content
echo "$BODY" >> "$OUTPUT_FILE"

# Verify the file was created
if [ -f "$OUTPUT_FILE" ]; then
    echo "✓ SKILL.md generated successfully"
    echo "  Source: $SPEC_FILE"
    echo "  Output: $OUTPUT_FILE"
    echo "  Size: $(wc -c < "$OUTPUT_FILE") bytes"
    echo "  Lines: $(wc -l < "$OUTPUT_FILE")"
else
    echo "✗ Failed to generate SKILL.md"
    exit 1
fi
