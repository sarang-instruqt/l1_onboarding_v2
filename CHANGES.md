# L1 Support Onboarding — v2 Enhancements

This version keeps all original pages and content, and adds interactive
activities and assessments per the proposed track structure.

## What changed
- **Knowledge checks (quizzes)** added after every key chapter and a
  **10-question final assessment** (`activities.hcl`). Auto-graded; no sandbox required.
- **"Try It Yourself" tool tabs** for Linear, Unthread, Grafana, Status Page,
  GCP Log Explorer and the Instruqt environment (`tabs.hcl` + new layouts in
  `layouts.hcl`). They open in a new window because these tools block iframe embedding.
- **Scenario-based** activity (sandbox outage) on Support Processes and a
  **hands-on triage** exercise on Ticket Handling.
- **Two new pages**: Customer Communication and Final Assessment.
- Removed the empty, unused `untitled-page-1.md`.

## Notes / things to confirm before publishing
- Tool URLs were taken from the existing content. Verify they match your
  workspace (especially the GCP Log Explorer project context).
- Validation of the *hands-on tool steps* is guided, not auto-graded: the tools
  are external SaaS with no sandbox state to check. Auto-grading would require
  adding a sandbox (`container`/`vm`) plus task validation scripts.
