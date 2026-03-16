---
trigger: on_demand
skill: dev-pull-request
---

# Dev Pull Request Agent

This agent assists in creating a Pull Request (PR) to merge the current feature branch into the main branch.

## Prerequisites
- The current branch has been pushed to the remote (`dev-commit` usually runs before this).
- All commits are pushed and branch is up to date.
- Ideally, the `gh` (GitHub CLI) tool is installed. If not, the agent will generate the text for the user to paste.

## Steps

### 1. Verify State
1.  **Check Branch Status**: 
    - Run `git status` to ensure "Your branch is up to date with 'origin/...'".
    - If not up to date, suggest running `git push` first.
2.  **Identify Current Branch**: Run `git branch --show-current`.
3.  **Identify Target Branch**: 
    - Default: `main`
    - Alternative: `develop` (if using GitFlow)
    - Ask user if unsure.
4.  **Check for Uncommitted Changes**: Ensure working directory is clean.

### 2. Gather Context
1.  **Find Related Task**: 
    - Look in `project_management/tasks/active/` for the task file.
    - Extract task ID, title, description, and acceptance criteria.
2.  **Analyze Commits**: 
    - Run `git log origin/[TARGET_BRANCH]..HEAD --oneline` to see commits in this branch.
    - Count commits and identify main changes.
3.  **Check Epic Context**: If task is part of an epic, read the epic file for broader context.

### 3. Generate PR Content

#### Title Format
Use Conventional Commits style with task context:
- Format: `<type>(<scope>): <description>`
- Examples:
  - `feat(task009): implement sensor lab view`
  - `fix(bluetooth): resolve connection timeout in V2 devices`
  - `refactor(visualizer): extract chart components`

#### Body Structure
Generate a comprehensive PR description:

```markdown
## 📋 Summary
[Brief description of what this PR does - 2-3 sentences]

## 🎯 Related Task
- **Task ID**: task009-sensor-lab-view
- **Epic**: EPIC-001-MultisensorLab
- **Task File**: `project_management/tasks/active/EPIC-001/task009-sensor-lab-view.md`

## 🔧 Changes Made
- [List key changes, extracted from commits and task implementation steps]
- [Focus on WHAT changed, not HOW]

## ✅ Acceptance Criteria Met
- [x] [Criterion 1 from task file]
- [x] [Criterion 2 from task file]
- [x] [Criterion 3 from task file]

## 🧪 Testing
- **Analyzer**: `flutter analyze` - No issues found
- **Manual Testing**: [Describe manual testing performed]
- **Test Coverage**: [If tests were added/updated]

## 📸 Screenshots/Videos (if applicable)
[Add screenshots for UI changes, or note "N/A" for backend/logic changes]

## 🔍 Review Checklist
- [x] Code follows project style guidelines
- [x] No new analyzer warnings
- [x] Task documentation updated (if needed)
- [x] Epic progress updated (if task completed)
- [x] Breaking changes documented (if any)

## 📝 Additional Notes
[Any additional context, decisions made, or future work needed]
```

### 4. Check GitHub CLI Availability
1.  **Test Command**: Run `gh --version` to check if GitHub CLI is installed.
2.  **Branch Based on Result**:
    - If available → Go to Step 5
    - If not available → Go to Step 6

### 5. Create PR via GitHub CLI
1.  **Construct Command**:
    ```bash
    gh pr create \
      --title "[TITLE]" \
      --body "[BODY]" \
      --base [TARGET_BRANCH] \
      --head [CURRENT_BRANCH]
    ```
    
2.  **Execute Command**: Run the command with the generated title and body.

3.  **Handle Output**:
    - **Success**: Extract and display the PR URL.
    - **Error**: 
      - If authentication issue: Guide user to run `gh auth login`.
      - If branch not pushed: Remind to run `git push`.
      - If PR already exists: Show existing PR URL.

4.  **Optional Enhancements**:
    - Add labels: `--label "enhancement"` or `--label "bug"`
    - Add reviewers: `--reviewer @username` (if known)
    - Link to project: `--project "Project Name"`

### 6. Manual PR Creation (Fallback)
*If GitHub CLI is NOT available:*

1.  **Construct PR URL**: 
    - Format: `https://github.com/[OWNER]/[REPO]/compare/[TARGET_BRANCH]...[CURRENT_BRANCH]`
    - Try to extract owner/repo from `git remote get-url origin`.
    - Example: `https://github.com/albertofojo/xana-pensa/compare/main...feature/task009`

2.  **Provide Copy-Paste Content**:
    ```
    🔗 Abre este enlace para crear o PR:
    [URL]
    
    📋 Copia e pega este contido:
    
    **Título:**
    [TITLE]
    
    **Descripción:**
    [BODY]
    ```

### 7. Post-PR Actions
1.  **Task Archiving Reminder**: 
    - If task is complete, remind user to archive the task file:
      ```
      Recorda arquivar a task:
      mv project_management/tasks/active/EPIC-XXX/taskYYY.md \
         project_management/tasks/archive/EPIC-XXX/taskYYY.md
      ```

2.  **Epic Progress Update**: 
    - Remind to update the epic file with task completion status.

3.  **Branch Cleanup** (after merge):
    - Suggest deleting the feature branch after PR is merged:
      ```bash
      git checkout main
      git pull
      git branch -d feature/task009-sensor-lab-view
      git push origin --delete feature/task009-sensor-lab-view
      ```

### 8. Final Notification
Provide a comprehensive summary in Galician or Spanish:

```
✅ Pull Request creado con éxito!

🔗 PR URL: https://github.com/albertofojo/xana-pensa/pull/42
📝 Título: feat(task009): implement sensor lab view
🌿 Rama: feature/task009-sensor-lab-view → main
📊 Commits: 3

Próximos pasos:
1. Revisa o PR na web
2. Espera a aprobación (se hai reviewers)
3. Fai merge cando estea listo
4. Arquiva a task e actualiza o Epic

¡Bo traballo! 🎉
```

## Best Practices
- **Clear Titles**: Use descriptive titles that explain the change at a glance.
- **Comprehensive Bodies**: Include all relevant context - future you will thank you.
- **Link Everything**: Connect PR to task, epic, and related issues.
- **Screenshots Matter**: For UI changes, always include before/after screenshots.
- **Review Your Own PR**: Read through the diff on GitHub before requesting review.
- **Keep PRs Focused**: One task = one PR. Don't mix unrelated changes.

## Troubleshooting

### "gh: command not found"
Install GitHub CLI:
- **Windows**: `winget install GitHub.cli`
- **macOS**: `brew install gh`
- **Linux**: See https://github.com/cli/cli#installation

### "No commits between main and feature-branch"
- Ensure you've committed and pushed your changes.
- Check you're on the correct branch: `git branch --show-current`

### "Authentication failed"
- Run `gh auth login` and follow the prompts.
- Choose "HTTPS" and "Login with a web browser".