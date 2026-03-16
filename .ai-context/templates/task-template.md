# taskXXX-short-description

**Epic:** EPIC-XXX - [Epic Name]
**Status:** Not Started | In Progress | Completed | Cancelled
**Created:** YYYY-MM-DD
**Branch:** ft/taskXXX-short-description

## Context

[Explain why this task is needed. What problem does it solve? What feature does it enable? Provide background that helps understand the motivation.]

## Epic Alignment

This task contributes to **EPIC-XXX: [Epic Name]** by:
- [How this task advances the Epic's goal]
- [What milestone or capability it unlocks]

## Technical Requirements

- [Requirement 1 - specific, measurable]
- [Requirement 2 - technical constraint or standard]
- [Requirement 3 - integration point or dependency]
- [Requirement 4 - performance/quality target]

## Implementation Steps

- [ ] **Step 1:** [Brief description]
- [ ] **Step 2:** [Brief description]
- [ ] **Step 3:** [Brief description]
- [ ] **Step 4:** [Brief description]

### Detailed Steps

#### Step 1: [Descriptive Title]

**What:** [What needs to be accomplished in this step]

**How:**
1. [Specific action 1]
2. [Specific action 2 with code pattern/reference]
3. [Specific action 3]

**Files:**
- `lib/path/to/file1.dart` - [What changes (create/modify/delete)]
- `lib/path/to/file2.dart` - [What changes]

**Example:**
```dart
// Code snippet or pattern to follow
class Example {
  // Implementation guidance
}
```

---

#### Step 2: [Descriptive Title]

**What:** [What needs to be accomplished]

**How:**
1. [Action 1]
2. [Action 2]
3. [Action 3]

**Files:**
- `lib/path/to/file.dart` - [Changes]

---

#### Step 3: [Descriptive Title]

[Repeat for all steps]

---

## Testing Requirements

### Unit Tests
- [ ] **Test:** [Description of what should be tested]
  - **File:** `test/path/to/file_test.dart`
  - **Scenario:** [What condition/input]
  - **Expected:** [Expected outcome]

- [ ] **Test:** [Description]
  - **File:** `test/path/to/file_test.dart`
  - **Scenario:** [Condition]
  - **Expected:** [Outcome]

### Widget Tests
- [ ] **Test:** [Description of UI test]
  - **File:** `test/path/to/widget_test.dart`
  - **Scenario:** [User interaction]
  - **Expected:** [Visual outcome]

### Integration Tests (if applicable)
- [ ] **Test:** [End-to-end scenario]
  - **File:** `integration_test/scenario_test.dart`
  - **Scenario:** [Full user flow]
  - **Expected:** [Complete outcome]

## Verification Plan

### Automated Checks
- [ ] Run `flutter analyze` - must pass without errors or warnings
- [ ] Run `flutter test` - all tests must pass
  - Target coverage: Domain 100%, Data >90%, Presentation >70%
- [ ] Run `flutter pub run build_runner build --delete-conflicting-outputs` (if data models changed)

### Manual Testing
1. [Manual test step 1 - specific user action]
2. [Manual test step 2 - expected result]
3. [Manual test step 3 - edge case to verify]

**Test Devices:**
- [ ] Android (emulator or physical)
- [ ] iOS (simulator or physical)

## Acceptance Criteria

- [ ] [Criterion 1 - specific, measurable, testable]
- [ ] [Criterion 2 - functional requirement met]
- [ ] [Criterion 3 - quality standard met]
- [ ] [Criterion 4 - no regressions introduced]

## Dependencies

- **Blocked By:** [taskYYY-other-task] - [Reason it blocks this task]
- **Blocks:** [taskZZZ-future-task] - [Reason this task blocks it]
- **Related To:** [taskAAA-related] - [How they're related]

## Notes

[Any additional notes, gotchas, considerations, or context that doesn't fit elsewhere]

**Potential Issues:**
- [Known risk or challenge]
- [Edge case to watch out for]

**References:**
- [Existing code pattern to follow]
- [Documentation to consult]

## References

- **Epic:** [Link to EPIC-XXX-[Name].md]
- **Design:** [Link to Figma/mockup if applicable]
- **Documentation:** [Link to relevant docs]
- **Related PR/Issue:** [Link if applicable]

---

## Template Usage Instructions

### Naming Convention
- **File:** `taskXXX-short-description.md`
  - `XXX` = Zero-padded task number (001, 025, 134)
  - `short-description` = kebab-case, 2-4 words (e.g., `ble-connection`, `dark-mode-toggle`)

### Location
- **Active:** `project_management/tasks/active/EPIC-XXX/`
- **Pending:** `project_management/tasks/pending/EPIC-XXX/`
- **Archive:** `project_management/tasks/archive/EPIC-XXX/` (when completed)
- **Cancelled:** `project_management/tasks/cancelled/EPIC-XXX/` (if cancelled)

### Status Values
- **Not Started:** Task created but work hasn't begun
- **In Progress:** Work is actively happening (marked `[/]` in task.md)
- **Completed:** All steps done, tests passing, archived (marked `[x]` in task.md)
- **Cancelled:** Task will not be implemented

### Git Branch
- **Format:** `ft/taskXXX-description`
- **Example:** `ft/task025-dark-mode-toggle`

### Fill Out Instructions
1. Replace all `[BRACKETED]` placeholders with actual content
2. Delete sections that don't apply (e.g., Integration Tests if not needed)
3. Be specific in implementation steps - include file paths, function names, patterns
4. Define clear, measurable acceptance criteria
5. Reference existing code patterns from the project

### Integration with Workflow
- Created by: `/task-creator` agent
- Executed by: `/task-runner` agent
- Tracked in: `project_management/task.md` (Sprint Backlog)
- Linked to: `project_management/epics/EPIC-XXX-[Name].md`
