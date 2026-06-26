SKILL_FILE := SKILL.md

# Install scribe skill into various agent platforms
# Usage: make install-kiro PROJECT=/path/to/your/project

.PHONY: install-kiro install-claude install-cursor install-generic install test

install-kiro:
	@test -n "$(PROJECT)" || (echo "Usage: make install-kiro PROJECT=/path/to/project" && exit 1)
	@mkdir -p $(PROJECT)/.kiro/skills/scribe
	@cp $(SKILL_FILE) $(PROJECT)/.kiro/skills/scribe/SKILL.md
	@echo "Installed to $(PROJECT)/.kiro/skills/scribe/SKILL.md"

install-claude:
	@test -n "$(PROJECT)" || (echo "Usage: make install-claude PROJECT=/path/to/project" && exit 1)
	@mkdir -p $(PROJECT)/.claude/skills
	@cp $(SKILL_FILE) $(PROJECT)/.claude/skills/scribe.md
	@echo "Installed to $(PROJECT)/.claude/skills/scribe.md"

install-cursor:
	@test -n "$(PROJECT)" || (echo "Usage: make install-cursor PROJECT=/path/to/project" && exit 1)
	@mkdir -p $(PROJECT)/.cursor/skills
	@cp $(SKILL_FILE) $(PROJECT)/.cursor/skills/scribe.md
	@echo "Installed to $(PROJECT)/.cursor/skills/scribe.md"

install-generic:
	@test -n "$(PROJECT)" || (echo "Usage: make install-generic PROJECT=/path/to/project" && exit 1)
	@mkdir -p $(PROJECT)/docs/skills
	@cp $(SKILL_FILE) $(PROJECT)/docs/skills/scribe.md
	@echo "Installed to $(PROJECT)/docs/skills/scribe.md"

install: install-kiro
	@echo "Default: installed for Kiro. Use install-claude, install-cursor, or install-generic for other platforms."

test:
	@echo "Running scribe-skill validation..."
	@echo ""
	@echo "1. Checking SKILL.md frontmatter..."
	@head -1 $(SKILL_FILE) | grep -q "^---" || (echo "FAIL: Missing frontmatter" && exit 1)
	@echo "   OK"
	@echo ""
	@echo "2. Checking required files..."
	@test -f README.md || (echo "FAIL: Missing README.md" && exit 1)
	@test -f LICENSE || (echo "FAIL: Missing LICENSE" && exit 1)
	@test -f CHANGELOG.md || (echo "FAIL: Missing CHANGELOG.md" && exit 1)
	@test -f CONTRIBUTING.md || (echo "FAIL: Missing CONTRIBUTING.md" && exit 1)
	@echo "   OK"
	@echo ""
	@echo "3. Checking examples..."
	@test -f examples/node-project/SKILL.md || (echo "FAIL: Missing node example" && exit 1)
	@test -f examples/python-monorepo/SKILL.md || (echo "FAIL: Missing python example" && exit 1)
	@test -f examples/ci/scribe-audit.yml || (echo "FAIL: Missing CI example" && exit 1)
	@echo "   OK"
	@echo ""
	@echo "4. Checking test fixtures..."
	@test -f test/fixture/src/auth/index.ts || (echo "FAIL: Missing test fixture" && exit 1)
	@test -f test/expected-artifacts.md || (echo "FAIL: Missing expected artifacts checklist" && exit 1)
	@echo "   OK"
	@echo ""
	@echo "All checks passed."
