# Devpost submission: copy each section into the matching field

---

## Project name
Estimate Guard for Jira

## Elevator pitch (short tagline)
Your team's own finished tickets warn you before you make the same bad estimate again, block work that starts on a number history disproves, and then grade whether the warning was right.

---

## Category
Apps for Software Teams

## Bonus prizes
None. (The app includes a Rovo agent and an MCP server, but Rovo is not available on my free site, so I could not demonstrate them. I am not claiming those bonuses.)

---

## Access / installation link
https://developer.atlassian.com/console/install/a5f34f57-1bb9-41ef-bc47-755ce38c9796?signature=AYABeKAP3cQ7xhpROW9RUwexYWYAAAADAAdhd3Mta21zAEthcm46YXdzOmttczp1cy13ZXN0LTI6NzA5NTg3ODM1MjQzOmtleS83MDVlZDY3MC1mNTdjLTQxYjUtOWY5Yi1lM2YyZGNjMTQ2ZTcAuAECAQB4CxqLTo9l4lqXuFjNim1xJM%2Bp%2F3TVP9xHS2BrU5DRRucBdJNxyQCfoa8BJcvE%2F6UotQAAAH4wfAYJKoZIhvcNAQcGoG8wbQIBADBoBgkqhkiG9w0BBwEwHgYJYIZIAWUDBAEuMBEEDA0icltrAEryHlJ5dgIBEIA7Aj0yIEfdR7%2FmvbDGaSjkq3LqrXjRdFd1Sur35h%2B5Vjx%2BfwnLkQUUimhUrHzVuQWUiWYrB1i0cx%2BGa8sAB2F3cy1rbXMAS2Fybjphd3M6a21zOmV1LXdlc3QtMTo3MDk1ODc4MzUyNDM6a2V5LzQ2MzBjZTZiLTAwYzMtNGRlMi04NzdiLTYyN2UyMDYwZTVjYwC4AQICAHi9bVMAkme4qVQX1fQHo6ePw3H40A7cGfz7yrmSfBWMXgFl7v5ER8UyggnfKSzyXKJPAAAAfjB8BgkqhkiG9w0BBwagbzBtAgEAMGgGCSqGSIb3DQEHATAeBglghkgBZQMEAS4wEQQMPYkvWEt21beFFxi9AgEQgDu67H3jYXLexdRqw6X4%2FrmIycM%2B6tOIO4XGy2oWI0c4CCdBxRNHX7RCtYympWJ5orgM15BXmPLFhEKczAAHYXdzLWttcwBLYXJuOmF3czprbXM6dXMtZWFzdC0xOjcwOTU4NzgzNTI0MzprZXkvNmMxMjBiYTAtNGNkNS00OTg1LWI4MmUtNDBhMDQ5NTJjYzU3ALgBAgIAeDYASx0XCjkny4iLV6vz%2BKtEGSGT6kdt0QRpkn6D%2FlVEAaHP2rlRL%2B3waz%2FW5WuazCUAAAB%2BMHwGCSqGSIb3DQEHBqBvMG0CAQAwaAYJKoZIhvcNAQcBMB4GCWCGSAFlAwQBLjARBAxcsnyBPDWcPcglTvMCARCAO3AmDvBOYSHAFTR4igKIL4BAlUMCBaibZ9bwUGoF94o3QvXJ5zVr5UkWbRIDq5%2FkbCrrkAntZGL0J7n2AgAAAAAMAAAQAAAAAAAAAAAAAAAAAI6eQSrBo0PDwUr81rh0SIn%2F%2F%2F%2F%2FAAAAAQAAAAAAAAAAAAAAAQAAADLy%2FW%2BpUjixlT1%2BICUdPwAkPXcACEjWcetOROqcAOUko80QLknAc4wYtCul4Mtorj62WRYPI7dNQ%2F1sWcjPw6OM%2F6M%3D&product=jira

## Testing instructions for judges (about 3 minutes)

1. **Install:** open the installation link above, choose your Jira site, click Install.
2. **Get history:** open any space and click the **Estimate Guard** tab.
   - If the space has no finished tickets, click **Load demo history**. It creates 8 finished tickets (labelled `estimate-guard-demo`): backend work ran about 2.5x over its estimate, frontend work was accurate.
   - If the space already has finished tickets with an Original estimate and logged time, the dashboard uses your real data instead.
3. **See the warning:** create a ticket with the label `backend` and an Original estimate of `2h`. Open it and click the **Estimate Guard** icon under the title. The panel turns red, suggests a realistic estimate, and names the past tickets it is based on.
4. **Fix it:** click **Recount**. The Original estimate is updated, and the panel turns green.
5. **Grading:** log time on the ticket and move it to **Done**. Within a minute, the Estimate Guard tab shows it under **Receipts** with the app's call, for example "warned, right".
6. **Optional, the gate:** Space settings > Work types > Task > Edit workflow > click **In Progress** > Add rule > **Estimate Guard - estimate is evidence-backed** > Update workflow. Now a backend ticket with a 2h estimate is refused when dragged to In Progress, and the refusal message names the tickets that prove it. Recount, and it moves. Add the label `estimate-override` to start anyway; overrides are graded too.

If "Load demo history" reports that the Original estimate field is not available, turn on time tracking (Settings > System > Time tracking) and add Original estimate and Time tracking to the Task work type.

---

## About the project

### Inspiration
Software teams underestimate the same kinds of work again and again. A "3 hour" backend ticket takes 8, the sprint slips, and nobody connects it to the last ten times it happened. Jira already holds the evidence: every finished ticket has an original estimate and the time actually logged. But it never puts that history in front of you at the moment you type the next estimate.

### What it does
Estimate Guard turns a project's finished tickets into a warning system with four steps:

1. **Predict:** a panel on every ticket compares its estimate with similar finished tickets (same labels, then same issue type). If similar work has run over, it says so ("Plan 6.4-9.8h. 3h has never worked here.") and lists the actual tickets as evidence.
2. **Decide:** one **Recount** click writes a realistic estimate back to the ticket.
3. **Guard (optional):** a workflow rule refuses to move a ticket to In Progress while its estimate is far below what the evidence shows. The message names the proof. Raising the estimate opens the gate; the label `estimate-override` lets the team start anyway.
4. **Settle and score:** when a ticket reaches Done, the app records what was planned, what happened, and what it had said beforehand. The project page shows drift per label and issue type, unplanned hours, and how often its own warnings were right, including whether overrides proved the team or the app right.

It only blocks on strong evidence: logged time (not calendar time), at least four comparable tickets, and a "severe" overrun. If anything goes wrong it lets the transition through, so it can never lock a team out of their board.

### How I built it
- **Forge** on the Node.js 24 runtime, **UI Kit** for all screens.
- Modules: `jira:projectPage`, `jira:issuePanel`, `jira:workflowValidator`, a `trigger` on issue updates, plus `rovo:agent`, `action` and `rovo:mcp` modules.
- All reads go through `api.asUser()`, so people only see data their own Jira permissions allow. The workflow gate and the Done trigger run as the app because they have no user session.
- **Forge Key-Value Storage** keeps the warnings, recounts and graded receipts. Search results are cached per user for two minutes.
- The prediction logic is a pure module with 27 automated tests (`npm test`).
- No external servers, no paid APIs, no LLM calls. Every number is calculated from the project's own history.

### Challenges
- **Not grading my own advice unfairly.** If a team accepts a recount, judging the new estimate would make every successful warning look like a false alarm. The app always grades against the estimate it originally warned about.
- **Not asking for more forever.** After a recount, the panel confirms instead of judging the new number again.
- **Empty sites.** A new Jira site has no history to learn from, so I added a one-click demo history that only appears on empty spaces and never mixes with real data.

### Accomplishments
- A closed loop inside Jira: warn, correct, block if needed, then grade the warning against what really happened.
- An app that reports its own accuracy, and admits when the team was right to override it.

### What I learned
Forge storage key rules, Jira's newer search API, workflow validators in team-managed spaces, and how much an honest "not enough history yet" message matters for trust.

### What's next
- Story-point teams: compare points against cycle time.
- Sending receipts into Teamwork Graph so other tools can use them.
- Testing the Rovo agent and MCP server on a site with Rovo enabled.

---

## How the project meets the technology requirement
Estimate Guard is a Forge app (Node.js runtime, UI Kit) that integrates with Jira: a project page, an issue panel, a workflow validator, and an issue-updated trigger. It reads and updates Jira work items through the Jira REST API with `@forge/api`, and stores its results in Forge Key-Value Storage. It also declares a Rovo agent, two Rovo actions and a Rovo MCP server.

## Built with
forge, jira, javascript, node.js, react, forge-ui-kit, forge-kvs

## Links
- Code: https://github.com/bspark23/Estimate-Guard
- Video: <PASTE YOUR YOUTUBE LINK HERE>
