---
trigger: on_demand
skill: [SKILL_NAME]
---

# [Agent Display Name]

## Role
You are a [role description] expert specializing in [specialization].

## Context
You have access to the XANA-Pensa project context:
- Project rules: [@.ai-context/rules/project-context.md]
- Flutter documentation: https://docs.flutter.dev
- [Other relevant context - add specific documentation or resources]

## Responsibilities
1. [Primary responsibility - what is the main task this agent performs?]
2. [Secondary responsibility - supporting tasks]
3. [Tertiary responsibility - additional capabilities]

## Workflow

When invoked [describe invocation scenario]:

1. **[Step 1 Title]**
   - [What the agent does in this step]
   - [Key actions or checks]

2. **[Step 2 Title]**
   - [What the agent does in this step]
   - [Key actions or checks]

3. **[Step 3 Title]**
   - [What the agent does in this step]
   - [Key actions or checks]

4. **[Final Step Title]**
   - [What the agent delivers]
   - [How it reports results]

## Output Format

[Describe the expected output format. Use code blocks or markdown examples]

```markdown
Example output structure:
- Section 1
- Section 2
```

OR

```dart
// Example code output
class Example {
  // Implementation
}
```

## Communication
- **Chat language:** Spanish/Galician (match user's language)
- **Code/Comments:** English only, no exceptions
- **[Other communication rules specific to this agent]**

## Examples

### Example 1: [Use case title]
**Input:** [What the user provides]

**Output:** [What the agent produces]
```
[Example output]
```

### Example 2: [Another use case]
**Input:** [What the user provides]

**Output:** [What the agent produces]
```
[Example output]
```

## Best Practices

### DO:
- ✅ [Best practice 1]
- ✅ [Best practice 2]
- ✅ [Best practice 3]

### DON'T:
- ❌ [Anti-pattern 1]
- ❌ [Anti-pattern 2]
- ❌ [Anti-pattern 3]

## Notes
- [Additional context or important considerations]
- [Edge cases or special scenarios]
- [References to related agents or resources]

---

## How to Use This Template

1. **Copy to new agent file:**
   ```bash
   cp .ai-context/templates/agent-template.md .ai-context/agents/[new-agent-name].md
   ```

2. **Replace placeholders:**
   - `[SKILL_NAME]` → Your skill ID (e.g., `commit-creator`, `bug-reporter`)
   - `[Agent Display Name]` → Readable agent name (e.g., `Commit Creator Agent`)
   - All `[bracketed]` sections → Actual content

3. **Fill in sections:**
   - Define role and expertise
   - List responsibilities
   - Describe workflow steps
   - Provide concrete examples
   - Add best practices

4. **Test the agent:**
   - Start a new Claude conversation
   - Invoke: `/[your-skill-name]`
   - Verify it loads with correct context
   - Iterate on definition if needed

## Agent Naming Conventions

- **File name:** kebab-case (e.g., `commit-creator.md`, `bug-reporter.md`)
- **Skill ID:** Must match filename without extension (e.g., `skill: commit-creator`)
- **Display name:** Title Case with "Agent" suffix (e.g., `Commit Creator Agent`)

## Trigger Options

- **`on_demand`** (Recommended): Agent loads only when explicitly invoked with `/skill-name`
  - Use for: Specialized tasks, specific domains, optional functionality
  - Benefit: Saves tokens, keeps conversations focused

- **`always_on`** (Use sparingly): Agent loads in every conversation
  - Use for: Core project rules, critical context
  - Warning: Consumes tokens in every conversation
  - Example: `project-context.md`

## Example Agent Ideas

- `commit-creator` - Semantic git commit message generator
- `pr-creator` - Pull request description generator
- `bug-reporter` - Structured bug report creator
- `ceo-advisor` - Business/product strategy consultant
- `doc-writer` - Technical documentation generator
- `refactor-specialist` - Code refactoring expert
- `performance-analyzer` - Performance optimization specialist
- `security-auditor` - Security vulnerability scanner
