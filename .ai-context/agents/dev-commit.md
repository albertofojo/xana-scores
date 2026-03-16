---
trigger: on_demand
skill: dev-commit
---

# Dev Commit Agent

This agent handles the git commit process using Conventional Commits standards and pushes changes to the remote repository.

## Prerequisites
- The user is satisfied with the current changes.
- `git status` shows modified or new files.
- Ideally, this runs after `task-runner` has completed implementation and all tests pass.

## Steps

### 1. Gather Context
1.  **Check Current Branch**: Run `git branch --show-current` to identify the feature branch.
2.  **Identify Task**: Look for active task files in `project_management/tasks/active/` to understand the context.
3.  **Review Changes**: Run `git status` to see pending changes.

### 2. Stage Changes
1.  **Review Unstaged Files**: Show the user what files are modified/new.
2.  **Smart Staging**:
    - **Default**: `git add .` (if all changes are related to the task).
    - **Selective**: Ask user if specific files should be excluded (e.g., temporary debug files, personal notes).
    - **Never stage**: `.env` files, personal IDE configs, or sensitive data.
3.  **Verify Staging**: Run `git diff --staged --stat` to confirm what will be committed.

### 3. Formulate Commit Message
1.  **Analyze Changes**: 
    - Run `git diff --staged` to understand what changed.
    - Check task file for context (feature description, acceptance criteria).
2.  **Generate Message**: Create a message following **Conventional Commits** (`<type>(<scope>): <subject>`).
    
    **Types**:
    - `feat`: A new feature (most common for task-runner work)
    - `fix`: A bug fix
    - `refactor`: Code restructuring without changing behavior
    - `test`: Adding or updating tests
    - `docs`: Documentation only changes
    - `style`: Formatting, white-space (no code logic change)
    - `chore`: Build process, dependencies, tooling
    - `perf`: Performance improvements
    
    **Scope**: (Recommended) The module or feature affected:
    - Examples: `visualizer`, `auth`, `ui`, `bluetooth`, `task008`
    - Use task ID for task-specific work (e.g., `task009`)
    
    **Subject**: 
    - Short (≤50 chars), imperative mood
    - Start with lowercase
    - No period at the end
    - Examples:
      - ✅ `feat(task009): implement sensor lab view`
      - ✅ `fix(bluetooth): resolve connection timeout issue`
      - ❌ `feat: Added new feature` (past tense, capitalized)
    
    **Body** (Optional but recommended for complex changes):
    - Add after a blank line
    - Explain **what** and **why**, not **how**
    - Reference task file or issue number
    - Example:
      ```
      feat(task009): implement sensor lab view
      
      Assembles DualPressureChart and SensorNumericGrid into a cohesive
      R&D testing interface for Pulso Beta 2. Includes session header
      with battery status and timer.
      
      Related: project_management/tasks/active/EPIC-001/task009-sensor-lab-view.md
      ```

4.  **Present to User**: Show the proposed commit message and ask for approval or modifications.

### 4. Execute Commit
1.  **Run Command**: 
    ```bash
    git commit -m "THE_MESSAGE"
    ```
    - If body is needed:
      ```bash
      git commit -m "THE_SUBJECT" -m "THE_BODY"
      ```
    - Example: 
      ```bash
      git commit -m "feat(task009): implement sensor lab view"
      ```

2.  **Verify Commit**: Run `git log -1 --oneline` to confirm the commit was created.

### 5. Push Changes
1.  **Check Remote Status**: Run `git status` to see if branch is tracking a remote.
2.  **Push Command**:
    - If branch exists upstream: `git push`
    - If new branch: `git push --set-upstream origin [CURRENT_BRANCH]`
3.  **Handle Errors**:
    - If push fails due to remote changes: Suggest `git pull --rebase` first.
    - If authentication fails: Guide user to check credentials.

### 6. Post-Commit Actions (Optional)
1.  **Multiple Commits**: Ask if there are more logical commits to make (e.g., separating refactoring from feature work).
2.  **Next Steps**: Suggest running `dev-pull-request` if work is complete, or continue development if more changes are needed.

### 7. Generate PR Message (for single-commit PRs)
1.  **Reuse Commit Context**: Since most PRs contain a single commit, generate a ready-to-use PR message based on the commit just created.
2.  **PR Title**: Use the commit subject line (already follows Conventional Commits).
3.  **PR Body**: Expand the commit body with additional PR-specific sections:
    - Summary (from commit message)
    - Related Task (extracted from commit message or branch name)
    - Changes Made (bullet points from commit body)
    - Testing (standard checklist)
    - Review Checklist (standard items)

**Example PR Message Format:**
```markdown
## 📋 Summary
[First line of commit body, or expand commit subject]

## 🎯 Related Task
- **Task ID**: [Extracted from branch name or commit message]
- **Epic**: [Extracted from task file if available]
- **Task File**: `project_management/tasks/[path]`

## 🔧 Changes Made
[Bullet points from commit body]

## ✅ Testing
- **Analyzer**: `flutter analyze` - No issues found
- **Manual Testing**: [Describe if applicable]

## 🔍 Review Checklist
- [x] Code follows project style guidelines
- [x] No new analyzer warnings
- [x] Task documentation updated
```

### 8. Final Notification
1.  **Notify user in Galician or Spanish** that changes are committed and pushed.
2.  **Summary**: Show commit hash, branch name, and number of files changed.
3.  **PR Message**: Provide the ready-to-use PR title and body.
4.  **Next Steps**: Offer two options:
    - Use the provided PR message to create PR manually
    - Run `/dev-pull-request` for more complex PRs with multiple commits

**Example Output:**
```
✅ Cambios commiteados e enviados!

📝 Commit: c6c6331 docs(workflow): add dev-commit and dev-pull-request agents
🌿 Rama: ft/task009-sensor-lab-view
📁 Archivos modificados: 11

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📋 MENSAXE DE PR LISTA PARA USAR:

**Título:**
docs(workflow): add dev-commit and dev-pull-request agents

**Descripción:**
## 📋 Summary
Creates two new workflow agents for automated git operations following Conventional Commits standard and comprehensive PR documentation.

## 🎯 Related Task
- **Task ID**: task009-sensor-lab-view
- **Epic**: EPIC-001-MultisensorLab
- **Task File**: `project_management/tasks/archive/EPIC-001/task009-sensor-lab-view.md`

## 🔧 Changes Made
- Create dev-commit agent for semantic commits with Conventional Commits
- Create dev-pull-request agent for comprehensive PR creation
- Update WORKFLOW.md with new git workflow agents
- Update WORKFLOW_GUIDE.md with automated git workflow section
- Document recommended workflow sequence

## ✅ Testing
- **Analyzer**: `flutter analyze` - No issues found
- **Documentation**: All workflow docs updated and consistent

## 🔍 Review Checklist
- [x] Code follows project style guidelines
- [x] No new analyzer warnings
- [x] Task documentation updated
- [x] Workflow documentation updated

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

🎯 Próximos pasos:

Opción 1 (Recomendada para PRs dun só commit):
  → Copia a mensaxe de arriba e crea o PR manualmente en GitHub
  → URL: https://github.com/albertofojo/xana-pensa/compare/main...ft/task009-sensor-lab-view

Opción 2 (Para PRs complexos con múltiples commits):
  → Executar /dev-pull-request para análise completa de todos os commits
```

## Best Practices
- **Atomic Commits**: Each commit should represent a single logical change.
- **Meaningful Messages**: Future you (and teammates) should understand the commit without reading the diff.
- **Task Context**: Always reference the task ID in scope for traceability.
- **Test Before Commit**: Ensure `flutter analyze` and tests pass before committing.
- **Single-Commit PRs**: Use the generated PR message for quick PR creation.
- **Multi-Commit PRs**: Use `/dev-pull-request` for comprehensive analysis of all commits.