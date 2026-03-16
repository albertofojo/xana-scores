# XANA-Pensa Development Workflow Guide

This document defines the development workflow for the XANA-Pensa project based on **Epics** and **Tasks**.

## 1. Philosophy

Development is organized via **Epics** (major goals or functional milestones) and **Tasks** (implementable units of work).

**Core Principle:** Nothing is developed without being associated with an Epic and defined in a Task.

## 2. Directory Structure

All management documentation resides in `d:\src\xana\xana-pensa\project_management`:

```text
/project_management
├── WORKFLOW_GUIDE.md           <-- This file. Knowledge base.
├── task.md                     <-- Sprint Backlog (all active tasks)
│
├── epics/                      <-- Epic definitions (Active & Completed)
│   ├── EPIC-001-MVP_VISUALIZER.md
│   ├── EPIC-002-INVENTORY_MANAGEMENT.md
│   └── EPIC-003-SMART_SESSIONS.md
│
└── tasks/
    ├── active/                 <-- Tasks in progress (In Progress)
    │   ├── EPIC-001/           <-- Subfolder per Epic
    │   │   └── task001-ble-connection.md
    │   └── EPIC-002/
    │       └── task010-instrument-crud.md
    │
    ├── pending/                <-- Tasks created but not yet scheduled (Backlog)
    │   └── EPIC-003/           <-- Subfolder per Epic
    │       └── task020-warmup-phase.md
    │
    ├── cancelled/              <-- Tasks that will not be implemented
    │   └── EPIC-002/
    │
    └── archive/                <-- Completed and verified tasks (Done)
        └── EPIC-001/           <-- Archive ordered by Epic
            ├── task001-visualizer-ui.md
            └── task002-pressure-chart.md
```

## 3. Development Lifecycle

### Step 1: New Request

When a new feature or change request arises:

1. **Does it belong to an active Epic?**
   - **YES**: Create a new Task
     - For immediate development: `tasks/active/EPIC-XXX/`
     - For the backlog: `tasks/pending/EPIC-XXX/`
     - If cancelled before starting: `tasks/cancelled/EPIC-XXX/`
   - **NO**: Evaluate if a new Epic needs to be created in `epics/`

> [!NOTE]
> Moving tasks to `pending` or `cancelled` is a **manual process**. No automated workflow should move tasks to these folders without explicit instruction.

### Step 2: Task Creation

Create a `taskXXX-short-description.md` file in the corresponding folder.

- **Location**: `tasks/active/EPIC-XXX/` (or `pending/` if not starting immediately)
- **Format**: Markdown
- **Naming**: `taskXXX-short-description.md`
  - `XXX` = Zero-padded task number (e.g., `001`, `025`, `134`)
  - `short-description` = kebab-case, 2-4 words (e.g., `ble-connection`, `instrument-crud`)
- **Mandatory Content**:
  - Context (why this task exists)
  - Epic association (`EPIC-XXX`)
  - Technical requirements
  - Implementation steps (checklist format)
  - Verification plan
  - Acceptance criteria
- **Registration**: Add the task to `task.md` (Sprint Backlog)

**Example:**
```markdown
## EPIC-001: MVP Visualizer
- [ ] task001-ble-connection.md - Implement BLE connection to Pulso sensor
- [/] task002-pressure-chart.md - Create real-time pressure chart
- [x] task003-sensor-mock.md - Implement MockPulsoRepository
```

### Step 3: Execution

1. **Mark as In Progress**: Update `task.md` with `[/]` for the task
2. **Create Git Branch**: Format: `ft/taskXXX-description`
   - Example: `ft/task002-pressure-chart`
3. **Implement Code**: Follow Clean Architecture and project standards
4. **Update Documentation**: If design changes, update task file or Epic

### Step 4: Completion & Archiving

1. **Verify the Task**:
   - Run `flutter analyze` (must pass)
   - Run `flutter test` (all tests pass)
   - Manual testing as defined in verification plan
   - Check acceptance criteria

2. **Mark as Completed**: Update `task.md` with `[x]`

3. **Archive the Task**:
   - Move file from `tasks/active/EPIC-XXX/taskXXX.md` to `tasks/archive/EPIC-XXX/taskXXX.md`
   - **Prune from `task.md`**: Remove the task from the `task.md` file (it is now preserved in the archive folder).

4. **Update Epic Progress**:
   - Update the Epic file with completed task
   - Calculate completion percentage
   - If all tasks done, mark Epic as `COMPLETED`

## 4. Epic Management

### Epic Structure

An Epic represents a major functional milestone or goal.

**Location:** `epics/EPIC-XXX-Description.md`

**Naming:**
- `EPIC-XXX` = Zero-padded Epic number (e.g., `EPIC-001`, `EPIC-010`)
- `Description` = PascalCase or UPPER_SNAKE_CASE (e.g., `MVP_Visualizer`, `InventoryManagement`)

**Content:**
- **Goal**: High-level description of what this Epic achieves
- **Value Proposition**: Why this matters for users/business
- **Planned Tasks**: List of tasks (active, pending, completed)
- **Status**: NOT_STARTED | IN_PROGRESS | COMPLETED
- **Progress**: X/Y tasks completed
- **Timeline**: Expected start/end (if applicable)

### Epic Lifecycle

1. **Creation**: Create `EPIC-XXX-Description.md` in `epics/`
2. **Activation**: When first task starts, mark Epic as `IN_PROGRESS`
3. **Tracking**: Update Epic file as tasks complete
4. **Closure**: When all tasks archived, mark Epic as `COMPLETED`

## 5. Task File Format

### Template

```markdown
# taskXXX-short-description

**Epic:** EPIC-XXX - [Epic Name]
**Status:** Not Started | In Progress | Completed | Cancelled
**Created:** YYYY-MM-DD
**Branch:** ft/taskXXX-short-description

## Context

[Why this task is needed. What problem it solves. Background information.]

## Epic Alignment

This task contributes to **EPIC-XXX: [Epic Name]** by:
- [How it advances the Epic goal]

## Technical Requirements

- [Requirement 1]
- [Requirement 2]
- [Requirement 3]

## Implementation Steps

- [ ] Step 1: [Description]
- [ ] Step 2: [Description]
- [ ] Step 3: [Description]
- [ ] Step 4: [Description]

### Detailed Steps

#### Step 1: [Title]
**What:** [What needs to be done]
**How:**
1. [Substep 1]
2. [Substep 2]

**Files:**
- `lib/path/to/file.dart` - [Changes]

#### Step 2: [Title]
[Repeat for each step]

## Testing Requirements

### Unit Tests
- [ ] Test: [Description]
- [ ] Test: [Description]

### Widget Tests
- [ ] Test: [Description]

### Integration Tests
- [ ] Test: [Description]

## Verification Plan

### Automated
- [ ] `flutter analyze` passes
- [ ] `flutter test` passes (100% for Domain, >90% for Data)
- [ ] `flutter pub run build_runner build` (if models changed)

### Manual
1. [Manual test step 1]
2. [Manual test step 2]
3. [Expected result]

## Acceptance Criteria

- [ ] [Criterion 1 - specific, measurable]
- [ ] [Criterion 2 - specific, measurable]
- [ ] [Criterion 3 - specific, measurable]

## Dependencies

- **Blocked By:** task025-another-task (if applicable)
- **Blocks:** task030-future-task (if applicable)

## Notes

[Additional context, gotchas, considerations]

## References

- [Link to Epic]
- [Link to design/mockup]
- [Link to related documentation]
```

## 6. Live Dashboard (`task.md`)

The `task.md` file serves as a **Live Dashboard**, tracking ONLY what is happening right now and what is coming next. It is not an archive.

**Format:**
```markdown
# Live Dashboard - XANA Pensa

Updated: YYYY-MM-DD

## In Progress (Current focus)

### EPIC-001: [Epic Name]
- [/] task002-description.md - Current status/action

## Pending (Next Up)

### EPIC-003: [Epic Name]
- [ ] task020-description.md - Planned for this week

---

## Epic Status Overview
[Table with high-level progress of all Epics]
```

**Update Frequency:**
- Mark `[/]` when starting a task.
- Mark `[x]` ONLY as a temporary state before archiving.
- **Archive & Remove**: Once a task is completed and verified, move the file to `tasks/archive/` and **REMOVE** the entry from `task.md`.
- Keep the file lean: If it's not being worked on or planned for immediate start, it shouldn't be here.

## 7. AI-Assisted Workflows

The XANA-Pensa project supports **three main workflows** for interacting with AI agents:

### 1. **Native Plan Mode** (Recommended for most features)
Claude explores → designs implementation plan → you approve → Claude executes.
**Best for:** New features, architectural changes, complex refactorings.

### 2. **Task Creator + Task Runner** (Structured Epic/Task Flow)
Breaking down an Epic into sub-tasks with specialized agents.
**Best for:** Standard development cycle, complex multi-step tasks, and teams.

### 3. **Direct Execution** (For simple/urgent tasks)
Request → Claude executes immediately (with verification).
**Best for:** Simple bug fixes, small wording changes, single-file edits.

---

## 8. Specialized AI Agents

The project includes specialized on-demand agents for specific needs. Invoke them using `/name`.

### `/epic-manager`
**Purpose:** Create and manage Epics.
- `list`: Shows all Epics and progress.
- `create`: Interactive prompt to define a new Epic.
- `complete`: Finalizes an Epic and triggers archiving.

### `/task-creator`
**Purpose:** Create structured task files aligned with an Epic.
**Process:**
1. Identifies Epic association.
2. Creates `taskXXX-description.md` in `tasks/active/EPIC-XXX/`.
3. Updates **Live Dashboard** (`task.md`).
4. Updates Epic file.

### `/task-runner`
**Purpose:** Executes tasks following the defined steps.
**Process:**
1. Reads Epic/Task for context.
2. Marks `[/]` in `task.md`.
3. Implements → Tests → Verifies.
4. Marks `[x]` (briefly) → Archives to `archive/` → **Removes from `task.md`**.

### `/dev-commit`
**Purpose:** Creates semantic commits (Conventional Commits).
- Gathers context from task files and branch.
- Generates message and executes push.

### `/dev-pull-request`
**Purpose:** Creates comprehensive Github Pull Requests.
- Verifies branch status.
- Generates PR body based on commits and task details.

### `/ble-expert` (On-demand)
**Purpose:** Debug Bluetooth and Pulso sensor issues. Use for connection failures, data parsing errors, or stream issues.

### `/test-writer` (On-demand)
**Purpose:** Generate comprehensive unit/widget tests following the AAA pattern and project coverage rules.

---

## 9. Examples & Scenarios

### New Feature (Standard Workflow)
```bash
1. /task-creator     # Define "implement dark mode" for EPIC-UX
2. /task-runner      # Implement steps, run tests
3. /dev-commit       # Commit changes: feat(ux): add dark mode
4. /dev-pull-request # Create PR for review
```

### Bug Fix (Direct Workflow)
```bash
1. "Bug: BLE parser crashes on empty strings. Use Direct Execution. Epic: EPIC-001"
2. [Agent fixes code]
3. "Verify fix"
4. [Agent runs tests]
5. /dev-commit
```

---

## 10. Quick Reference Guide

### Common Commands
- `/epic-manager list` - Current project status.
- `/task-creator "New feature: [X]"` - Quick task creation.
- `/task-runner [task-path]` - Implement a task.
- `/dev-commit` - Sync changes with repo.
- `/dev-pull-request` - Open PR for merging.

### File Locations
- **Workflow Guide:** `project_management/WORKFLOW_GUIDE.md` (This file)
- **Live Dashboard:** `project_management/task.md`
- **Active Epics:** `project_management/epics/`
- **Current Tasks:** `project_management/tasks/active/`
- **Archive:** `project_management/tasks/archive/`

---

## 11. Best Practices

### DO:
- ✅ Update `task.md` immediately when starting tasks.
- ✅ Prune `task.md` immediately after archiving tasks.
- ✅ Use **Plan Mode** for complex architecture changes.
- ✅ Archive tasks promptly after completion.
- ✅ Follow git branch naming: `ft/taskXXX-description`.

### DON'T:
- ❌ Start coding without an active task or clear request.
- ❌ Leave completed tasks in `task.md`.
- ❌ Skip `flutter analyze` or `flutter test` before committing.
- ❌ Merge without archiving the task file.

---

**Last Updated:** 2026-03-16
**Version:** 1.2 (Unified AI Flow)
