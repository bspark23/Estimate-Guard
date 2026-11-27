# Marketplace listing: Estimate Guard

Copy each part into the matching field. If a field has a character limit and the text is too long, tell me.

## App name
Estimate Guard

## Tagline / summary (short)
Warns when an estimate is too low, using your team's own finished work as proof.

## Category suggestions
Project management, Time tracking, Reports

## Keywords
estimation, estimates, time tracking, sprint planning, forecasting, workflow validator, accuracy

## Highlights (3 blocks: title, summary, screenshot)

**1. See where your team underestimates**
Every label and issue type, ranked by how far actual time drifts from the original estimate. Built from your own completed Jira work.
Screenshot: `screenshots/1-accuracy.png`

**2. A warning with proof, on every ticket**
The panel compares a new ticket with similar finished ones, suggests a realistic estimate, and names the tickets it is based on. One click updates the estimate.
Screenshot: `screenshots/2-panel.png`

**3. Stop unrealistic estimates at the door**
An optional workflow rule refuses to start work when the estimate is far below the evidence, and opens as soon as it is fixed. Every warning is graded when the ticket is done.
Screenshot: `screenshots/3-gate.png`

## Full description
Software teams underestimate the same kinds of work again and again. Jira already stores the original estimate and the time logged, but never puts them side by side when the next estimate is made. Estimate Guard does.

**Estimation Accuracy page.** A tab in each space shows, for every label and issue type, the average estimate, the average time actually logged, and the drift between them, worst first.

**Warning on the ticket.** When a new ticket's estimate is too low compared with similar finished tickets, the panel says so, suggests a realistic range, and lists the past tickets it used, so every number can be checked.

**One-click recount.** Accept the suggestion and the original estimate is updated, as you, in the ticket history.

**Optional workflow gate.** Admins can add the Estimate Guard rule to the "In Progress" transition. A ticket whose estimate is far below the evidence cannot start until it is raised. Teams that know better can add the label `estimate-override`. The rule lets the transition through if anything goes wrong, so it can never lock a team out.

**Receipts: the app grades itself.** When a ticket reaches Done, Estimate Guard records planned vs. actual and whether it warned. The accuracy page shows how often its warnings were right, and credits the team when an override proved the app wrong.

**Try it in a minute.** An empty space offers "Load demo history", which creates 8 clearly labelled example tickets.

**Privacy by design.** Reads Jira only with each user's own permissions. Measures areas of work, never individual people. No external servers, no AI services. All data stays in Atlassian's Forge platform.

## Links
- Documentation: https://github.com/bspark23/Estimate-Guard#readme
- Privacy policy: https://github.com/bspark23/Estimate-Guard/blob/main/PRIVACY.md
- End user terms (EULA): https://github.com/bspark23/Estimate-Guard/blob/main/TERMS.md
- Support: adaoma2826@gmail.com
- Issue tracker (if asked): https://github.com/bspark23/Estimate-Guard/issues

## Pricing
Free

## Images
- Logo: `marketplace/logo.png` (144×144)
- Banner: `marketplace/banner.png` (1120×548)
- Screenshots: `marketplace/screenshots/*-1840x900.png` (made by `fit-screenshots.ps1`)
