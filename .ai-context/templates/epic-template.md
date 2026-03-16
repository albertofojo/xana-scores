# EPIC-XXX: [Epic Title]

**Status:** NOT_STARTED | IN_PROGRESS | COMPLETED
**Created:** YYYY-MM-DD
**Owner:** [Team/Person if applicable]
**Target:** [Timeline/quarter if applicable]

## Goal

[High-level description of what this Epic achieves. 2-3 sentences describing the functional milestone or major capability being delivered.]

## Value Proposition

### For Users
[How this Epic benefits end users. What problem does it solve? What new capability does it unlock? Focus on user outcomes.]

### For Business
[Strategic value. How does this support business goals? Market differentiation? Revenue impact? User acquisition/retention?]

### For XANA Ecosystem
[How this fits into the broader XANA vision (Pulso hardware + Pensa software). Does it unlock new Pulso use cases? Does it establish Pensa as standalone value?]

## Success Criteria

- [ ] [Measurable criterion 1 - must be objective and verifiable]
- [ ] [Measurable criterion 2 - functional capability delivered]
- [ ] [Measurable criterion 3 - quality or performance target met]

## Planned Tasks

### Not Started
- [ ] [Tasks will be added here by task-creator]
- [ ] (Use format: taskXXX-description.md - Brief description)

### In Progress
- [/] [Tasks move here when status changes to In Progress]
- [/] (Marked with [/] in task.md)

### Completed
- [x] [Tasks move here when archived]
- [x] (Marked with [x] in task.md after verification)

## Progress

**Total Tasks:** 0
**Completed:** 0 (0%)
**In Progress:** 0
**Not Started:** 0

**Last Updated:** YYYY-MM-DD

## Dependencies

### Requires (Blocked By)
- **EPIC-XXX:** [Epic Name] - [Why this Epic must complete first]

### Enables (Unlocks)
- **EPIC-YYY:** [Epic Name] - [How completing this Epic enables that one]

## Technical Considerations

### Architecture
- [Key architectural decision or pattern]
- [Layer affected: Domain/Data/Presentation]

### Technologies
- [Library or framework to use]
- [Integration point or service]

### Performance
- [Performance target or consideration]
- [Optimization strategy]

### Security
- [Security requirement or consideration]

## User Stories (High-Level)

- **As a** [user type], **I want to** [goal], **so that** [benefit]
- **As a** [user type], **I want to** [goal], **so that** [benefit]
- **As a** [user type], **I want to** [goal], **so that** [benefit]

## Out of Scope

[What this Epic explicitly does NOT include. Helps prevent scope creep.]

- [Feature or capability that's out of scope]
- [Related functionality deferred to future Epic]

## Risks & Mitigation

| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|------------|
| [Risk description] | High/Med/Low | High/Med/Low | [How to mitigate] |
| [Risk description] | High/Med/Low | High/Med/Low | [How to mitigate] |

## Notes

[Additional context, assumptions, constraints, or important information that doesn't fit elsewhere.]

## References

- **Design:** [Link to Figma, mockups, wireframes]
- **Documentation:** [Link to specs, requirements, research]
- **Market Research:** [Link to user feedback, competitive analysis]
- **Related Epics:** [Links to dependent or related Epics]

---

## Template Usage Instructions

### Naming Convention
- **File:** `EPIC-XXX-[Name].md`
  - `EPIC-XXX` = Zero-padded Epic number (EPIC-001, EPIC-010)
  - `[Name]` = PascalCase or UPPER_SNAKE_CASE (e.g., `MVP_Visualizer`, `InventoryManagement`)

### Location
- **Path:** `project_management/epics/`

### Status Values
- **NOT_STARTED:** Epic defined but no tasks have started
- **IN_PROGRESS:** At least one task is active or completed
- **COMPLETED:** All tasks archived, Epic achieved

### Progress Tracking
Update the Progress section as tasks complete:
```markdown
## Progress

**Total Tasks:** 10
**Completed:** 3 (30%)
**In Progress:** 2
**Not Started:** 5

**Last Updated:** 2026-02-13
```

### Task Lists
Move tasks between sections as they progress:
```markdown
### Not Started
- [ ] task015-sharing-permissions.md - Implement role-based sharing

### In Progress
- [/] task013-instrument-sharing.md - Enable instrument sharing
- [/] task014-export-inventory.md - Add CSV export

### Completed
- [x] task010-instrument-crud.md - Basic CRUD operations
- [x] task011-logout-button.md - User logout functionality
- [x] task012-maintenance-log.md - Track maintenance history
```

### Creating an Epic

Use the `/epic-manager` agent:
```
/epic-manager create

Title: Advanced Analytics
Description: Provide musicians with insights...
Value Proposition: Data-driven improvement...
```

### Updating an Epic

Use the `/epic-manager` agent:
```
/epic-manager update EPIC-004 status IN_PROGRESS
/epic-manager progress EPIC-004
/epic-manager complete EPIC-004
```

### Best Practices

1. **Keep Epics focused:** 5-15 tasks per Epic, spanning 2-8 weeks
2. **Align with XANA vision:** Reference Executive Summary for strategic fit
3. **Define measurable success:** Clear criteria for "done"
4. **Track dependencies:** Understand Epic sequencing
5. **Update regularly:** Keep progress current for planning
6. **Celebrate completion:** Epics are major milestones!

### Integration with Workflow

- **Created by:** `/epic-manager` agent or manually
- **Referenced by:** All tasks via "Epic Alignment" section
- **Tracked in:** `project_management/epics/` directory
- **Reported in:** Sprint Backlog (`task.md`) shows tasks grouped by Epic
