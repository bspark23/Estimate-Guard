# Devpost submission: Estimate Guard for Jira

Copy each section into the matching Devpost field.

---

## Project name
Estimate Guard for Jira

## Elevator pitch (short tagline)
Warns you when your estimate is too low, using your own team's finished tickets as proof, and can stop the work from starting until the number is honest.

## Category
Apps for Software Teams

## Marketplace status
Estimate Guard was submitted for a free public Marketplace listing on Nov 27, 2026 and is currently pending Atlassian approval (review ticket: https://ecosystem.atlassian.net/servicedesk/customer/portal/34/ECOHELP-190811). While a listing is in review Atlassian does not allow installation links, so I also published this separate copy of the same app so that you can install and try it today: https://developer.atlassian.com/console/install/a5f34f57-1bb9-41ef-bc47-755ce38c9796?signature=AYABeKAP3cQ7xhpROW9RUwexYWYAAAADAAdhd3Mta21zAEthcm46YXdzOmttczp1cy13ZXN0LTI6NzA5NTg3ODM1MjQzOmtleS83MDVlZDY3MC1mNTdjLTQxYjUtOWY5Yi1lM2YyZGNjMTQ2ZTcAuAECAQB4CxqLTo9l4lqXuFjNim1xJM%2Bp%2F3TVP9xHS2BrU5DRRucBdJNxyQCfoa8BJcvE%2F6UotQAAAH4wfAYJKoZIhvcNAQcGoG8wbQIBADBoBgkqhkiG9w0BBwEwHgYJYIZIAWUDBAEuMBEEDA0icltrAEryHlJ5dgIBEIA7Aj0yIEfdR7%2FmvbDGaSjkq3LqrXjRdFd1Sur35h%2B5Vjx%2BfwnLkQUUimhUrHzVuQWUiWYrB1i0cx%2BGa8sAB2F3cy1rbXMAS2Fybjphd3M6a21zOmV1LXdlc3QtMTo3MDk1ODc4MzUyNDM6a2V5LzQ2MzBjZTZiLTAwYzMtNGRlMi04NzdiLTYyN2UyMDYwZTVjYwC4AQICAHi9bVMAkme4qVQX1fQHo6ePw3H40A7cGfz7yrmSfBWMXgFl7v5ER8UyggnfKSzyXKJPAAAAfjB8BgkqhkiG9w0BBwagbzBtAgEAMGgGCSqGSIb3DQEHATAeBglghkgBZQMEAS4wEQQMPYkvWEt21beFFxi9AgEQgDu67H3jYXLexdRqw6X4%2FrmIycM%2B6tOIO4XGy2oWI0c4CCdBxRNHX7RCtYympWJ5orgM15BXmPLFhEKczAAHYXdzLWttcwBLYXJuOmF3czprbXM6dXMtZWFzdC0xOjcwOTU4NzgzNTI0MzprZXkvNmMxMjBiYTAtNGNkNS00OTg1LWI4MmUtNDBhMDQ5NTJjYzU3ALgBAgIAeDYASx0XCjkny4iLV6vz%2BKtEGSGT6kdt0QRpkn6D%2FlVEAaHP2rlRL%2B3waz%2FW5WuazCUAAAB%2BMHwGCSqGSIb3DQEHBqBvMG0CAQAwaAYJKoZIhvcNAQcBMB4GCWCGSAFlAwQBLjARBAxcsnyBPDWcPcglTvMCARCAO3AmDvBOYSHAFTR4igKIL4BAlUMCBaibZ9bwUGoF94o3QvXJ5zVr5UkWbRIDq5%2FkbCrrkAntZGL0J7n2AgAAAAAMAAAQAAAAAAAAAAAAAAAAAI6eQSrBo0PDwUr81rh0SIn%2F%2F%2F%2F%2FAAAAAQAAAAAAAAAAAAAAAQAAADLy%2FW%2BpUjixlT1%2BICUdPwAkPXcACEjWcetOROqcAOUko80QLknAc4wYtCul4Mtorj62WRYPI7dNQ%2F1sWcjPw6OM%2F6M%3D&product=jira

(The app also includes a Rovo agent and an MCP server, but Rovo is not available on my free Jira site, so I could not demonstrate them working and do not claim those prizes.)

---

## About the project

### Inspiration
Every software team underestimates. A ticket estimated at 3 hours takes 8, sprints slip, and nobody connects the two, because Jira stores the estimate and the logged time but never puts them side by side. The data needed to fix this is already in Jira. Nobody uses it at the moment the estimate is made.

### What it does
Estimate Guard turns a team's finished tickets into a check on every new estimate.

1. **Estimation Accuracy page.** A tab in each Jira space shows, for every label and issue type, the average original estimate, the average time actually logged, and the drift (actual / estimate), worst first. Example: backend work takes 2.5x its estimate, frontend is accurate.
2. **Warning on the ticket.** The panel on a new ticket compares it with similar finished tickets (same labels, then same issue type). If the estimate is too low, it says so, suggests a realistic range, and names the three past tickets it is based on, with their estimate and logged hours. Every number can be checked by clicking the ticket.
3. **One-click Recount.** A button writes the suggested estimate back into the ticket's Original estimate, as the user, so it shows in the ticket history.
4. **Workflow gate (optional).** An admin can add the Estimate Guard rule to the "In Progress" transition. Then a ticket whose estimate is far below the evidence cannot start. The error message names the proof and says what to do. It opens as soon as the estimate meets the evidence. A team that knows better can add the label `estimate-override` to start anyway.
5. **Receipts: the app grades itself.** When a ticket reaches Done, a trigger records planned vs. actual and whether Estimate Guard warned. The accuracy page then shows "warnings that were right", "silent overruns" and "unplanned work" in hours. Overrides are graded too: "overridden, we were right" or "overridden, team was right".

Two design choices matter:
- **It measures areas of work, never people.** All numbers are per label and issue type. There is no per-person ranking.
- **It is careful about when to block.** The gate only blocks on logged time (not calendar time), with at least 4 comparable tickets, and it lets the transition through if anything goes wrong, so it can never lock a team out of its board.

### How I built it
- **Forge** on the Node.js 24 runtime, with **UI Kit** for all screens.
- Modules: `jira:projectPage` (accuracy page), `jira:issuePanel` (warning + Recount), `jira:workflowValidator` (the gate), and a `trigger` on issue updates (receipts).
- **Forge storage** keeps the first warning per ticket, accepted recounts and receipts, so the app can grade what it said before the work started, not after.
- All Jira reads use the **Jira REST API** with `api.asUser()`, so users only see what their own permissions allow. The search cache is stored per user for the same reason.
- The prediction logic is plain JavaScript with no Forge imports, covered by **27 unit tests**.
- No external servers, no paid APIs, no AI model calls. Every number is calculated from the team's own Jira data.

### Challenges I ran into
- **Grading fairly after a recount.** If the team takes the advice and raises 3h to 8h, judging the new 8h would make every correct warning look like a false alarm, and the panel would keep asking for more. The app always judges the estimate the team first gave.
- **Teams that don't log time.** The app falls back to calendar time, marks that evidence as rough, and never lets it block work.
- **Empty sites.** A new install has no history to learn from, so the accuracy page offers a "Load demo history" button that creates 8 clearly labelled example tickets. It refuses to run if the space already has finished work.

### Accomplishments I'm proud of
- The full loop works end to end in Jira: history, warning, recount, gate, Done, and a graded receipt.
- The app is accountable: it shows how often its own warnings were right, and it credits the team when an override proves the app wrong.

### What I learned
How Forge modules fit together (panels, workflow rules, triggers and storage), and that a warning only changes behaviour when it is specific, provable, and offers a one-click fix.

### What's next
- Story-point teams: compare points with cycle time instead of hours.
- Sprint view: total hidden work across all tickets in the next sprint.
- Testing the included Rovo agent ("Estimate Coach") and MCP tools on a site with Rovo.

---

## Built with
forge, jira, javascript, node.js, react, ui-kit, forge-storage, jira-rest-api

## Try it out links
- GitHub: https://github.com/bspark23/Estimate-Guard
- Installation link: https://developer.atlassian.com/console/install/a5f34f57-1bb9-41ef-bc47-755ce38c9796?signature=AYABeKAP3cQ7xhpROW9RUwexYWYAAAADAAdhd3Mta21zAEthcm46YXdzOmttczp1cy13ZXN0LTI6NzA5NTg3ODM1MjQzOmtleS83MDVlZDY3MC1mNTdjLTQxYjUtOWY5Yi1lM2YyZGNjMTQ2ZTcAuAECAQB4CxqLTo9l4lqXuFjNim1xJM%2Bp%2F3TVP9xHS2BrU5DRRucBdJNxyQCfoa8BJcvE%2F6UotQAAAH4wfAYJKoZIhvcNAQcGoG8wbQIBADBoBgkqhkiG9w0BBwEwHgYJYIZIAWUDBAEuMBEEDA0icltrAEryHlJ5dgIBEIA7Aj0yIEfdR7%2FmvbDGaSjkq3LqrXjRdFd1Sur35h%2B5Vjx%2BfwnLkQUUimhUrHzVuQWUiWYrB1i0cx%2BGa8sAB2F3cy1rbXMAS2Fybjphd3M6a21zOmV1LXdlc3QtMTo3MDk1ODc4MzUyNDM6a2V5LzQ2MzBjZTZiLTAwYzMtNGRlMi04NzdiLTYyN2UyMDYwZTVjYwC4AQICAHi9bVMAkme4qVQX1fQHo6ePw3H40A7cGfz7yrmSfBWMXgFl7v5ER8UyggnfKSzyXKJPAAAAfjB8BgkqhkiG9w0BBwagbzBtAgEAMGgGCSqGSIb3DQEHATAeBglghkgBZQMEAS4wEQQMPYkvWEt21beFFxi9AgEQgDu67H3jYXLexdRqw6X4%2FrmIycM%2B6tOIO4XGy2oWI0c4CCdBxRNHX7RCtYympWJ5orgM15BXmPLFhEKczAAHYXdzLWttcwBLYXJuOmF3czprbXM6dXMtZWFzdC0xOjcwOTU4NzgzNTI0MzprZXkvNmMxMjBiYTAtNGNkNS00OTg1LWI4MmUtNDBhMDQ5NTJjYzU3ALgBAgIAeDYASx0XCjkny4iLV6vz%2BKtEGSGT6kdt0QRpkn6D%2FlVEAaHP2rlRL%2B3waz%2FW5WuazCUAAAB%2BMHwGCSqGSIb3DQEHBqBvMG0CAQAwaAYJKoZIhvcNAQcBMB4GCWCGSAFlAwQBLjARBAxcsnyBPDWcPcglTvMCARCAO3AmDvBOYSHAFTR4igKIL4BAlUMCBaibZ9bwUGoF94o3QvXJ5zVr5UkWbRIDq5%2FkbCrrkAntZGL0J7n2AgAAAAAMAAAQAAAAAAAAAAAAAAAAAI6eQSrBo0PDwUr81rh0SIn%2F%2F%2F%2F%2FAAAAAQAAAAAAAAAAAAAAAQAAADLy%2FW%2BpUjixlT1%2BICUdPwAkPXcACEjWcetOROqcAOUko80QLknAc4wYtCul4Mtorj62WRYPI7dNQ%2F1sWcjPw6OM%2F6M%3D&product=jira

---

## Testing instructions for judges (the "Access" field)

**Install (1 minute)**
1. Open the installation link: https://developer.atlassian.com/console/install/a5f34f57-1bb9-41ef-bc47-755ce38c9796?signature=AYABeKAP3cQ7xhpROW9RUwexYWYAAAADAAdhd3Mta21zAEthcm46YXdzOmttczp1cy13ZXN0LTI6NzA5NTg3ODM1MjQzOmtleS83MDVlZDY3MC1mNTdjLTQxYjUtOWY5Yi1lM2YyZGNjMTQ2ZTcAuAECAQB4CxqLTo9l4lqXuFjNim1xJM%2Bp%2F3TVP9xHS2BrU5DRRucBdJNxyQCfoa8BJcvE%2F6UotQAAAH4wfAYJKoZIhvcNAQcGoG8wbQIBADBoBgkqhkiG9w0BBwEwHgYJYIZIAWUDBAEuMBEEDA0icltrAEryHlJ5dgIBEIA7Aj0yIEfdR7%2FmvbDGaSjkq3LqrXjRdFd1Sur35h%2B5Vjx%2BfwnLkQUUimhUrHzVuQWUiWYrB1i0cx%2BGa8sAB2F3cy1rbXMAS2Fybjphd3M6a21zOmV1LXdlc3QtMTo3MDk1ODc4MzUyNDM6a2V5LzQ2MzBjZTZiLTAwYzMtNGRlMi04NzdiLTYyN2UyMDYwZTVjYwC4AQICAHi9bVMAkme4qVQX1fQHo6ePw3H40A7cGfz7yrmSfBWMXgFl7v5ER8UyggnfKSzyXKJPAAAAfjB8BgkqhkiG9w0BBwagbzBtAgEAMGgGCSqGSIb3DQEHATAeBglghkgBZQMEAS4wEQQMPYkvWEt21beFFxi9AgEQgDu67H3jYXLexdRqw6X4%2FrmIycM%2B6tOIO4XGy2oWI0c4CCdBxRNHX7RCtYympWJ5orgM15BXmPLFhEKczAAHYXdzLWttcwBLYXJuOmF3czprbXM6dXMtZWFzdC0xOjcwOTU4NzgzNTI0MzprZXkvNmMxMjBiYTAtNGNkNS00OTg1LWI4MmUtNDBhMDQ5NTJjYzU3ALgBAgIAeDYASx0XCjkny4iLV6vz%2BKtEGSGT6kdt0QRpkn6D%2FlVEAaHP2rlRL%2B3waz%2FW5WuazCUAAAB%2BMHwGCSqGSIb3DQEHBqBvMG0CAQAwaAYJKoZIhvcNAQcBMB4GCWCGSAFlAwQBLjARBAxcsnyBPDWcPcglTvMCARCAO3AmDvBOYSHAFTR4igKIL4BAlUMCBaibZ9bwUGoF94o3QvXJ5zVr5UkWbRIDq5%2FkbCrrkAntZGL0J7n2AgAAAAAMAAAQAAAAAAAAAAAAAAAAAI6eQSrBo0PDwUr81rh0SIn%2F%2F%2F%2F%2FAAAAAQAAAAAAAAAAAAAAAQAAADLy%2FW%2BpUjixlT1%2BICUdPwAkPXcACEjWcetOROqcAOUko80QLknAc4wYtCul4Mtorj62WRYPI7dNQ%2F1sWcjPw6OM%2F6M%3D&product=jira
2. Click **Get app**, choose your Jira site, click **Install**.
   If the Estimate Guard workflow rule is already on the space you chose, tickets with an estimate below the evidence cannot move to **In Progress**. That is step 8, shown there as a feature; nothing is broken.

**See the accuracy page (1 minute)**
3. Open any space, then the **Estimate Guard** tab at the top.
4. If the space has finished tickets with an original estimate and logged time, it analyses them straight away.
   If it is empty, click **Load demo history**. It creates 8 finished example tickets labelled `estimate-guard-demo` (backend ran ~2.5x over, frontend was accurate). After a few seconds the page shows backend in red and frontend in green.
   If it reports that the Original estimate field is missing: turn on time tracking (Settings > System > Time tracking) and add "Original estimate" and "Time tracking" to the work type (Space settings > Work types > Task).

**See the warning and Recount (1 minute)**
5. Create a ticket with the label `backend` and set its **Original estimate** to `3h`.
6. Open it and click the **Estimate Guard** icon under the title. A red warning appears with the three past tickets it is based on.
7. Click **Recount**. The estimate changes and the panel turns green.

**Optional: the workflow gate (2 minutes)**
8. Space settings > Work types > Task > **Edit workflow** > select **In Progress** > **Add rule** > **Estimate Guard - estimate is evidence-backed** > Select > **Update workflow**.
9. Create another `backend` ticket with a `2h` estimate and drag it to **In Progress**. It is refused, and the message names the proof. Recount it, and the move works.

**Optional: receipts**
10. Log time on a warned ticket and move it to **Done**. Within a minute, the Estimate Guard tab lists it under **Receipts** as "warned, right" or "warned, false alarm".

---

## Video script (about 3.5 minutes, must be under 5)

**Before recording**
- Record on **mbatab14b.atlassian.net**. It runs the production version, so there is no "Dev" badge, and it already has the demo history.
- Add the gate rule to its workflow (steps 8 above).
- Close other tabs, hide notifications and pop-ups, accept the cookie banner, zoom the browser to 110-125% so text is readable.
- Record with OBS or Windows Game Bar (Win+G). Speak slowly. Re-record any scene you stumble on and join the clips.
- Upload to YouTube as **Public**.

| Time | What to show | What to say |
| --- | --- | --- |
| 0:00-0:25 | Jira board, or a plain title slide "Estimate Guard" | "Every software team underestimates. A ticket we call 3 hours takes 8, the sprint slips, and nobody checks why. Jira already knows: it has the estimate and the time we logged. It just never puts them side by side. Estimate Guard does, and it warns you before you make the same mistake again." |
| 0:25-1:00 | **Estimate Guard tab**: score cards, then the "Where we underestimate" table | "This is the Estimate Guard tab. It reads every finished ticket in this space and compares the original estimate with the time actually logged. Worst first: backend work takes 2.5 times what we estimate. Frontend is accurate. These are real Jira tickets, not hardcoded numbers." |
| 1:00-1:50 | Create a ticket "Webhooks endpoint", label backend, estimate 3h. Open it, click the Estimate Guard icon. Click one of the cited tickets. | "Now I'm planning a new backend ticket and I say 3 hours. Estimate Guard has already compared it with similar finished work. It tells me 3 hours has never worked here, and it shows why: these three tickets, estimated at 4 hours, each took about 10." *(click one)* "Every number can be checked." |
| 1:50-2:10 | Click **Recount**. Show the panel turn green and the estimate field change. | "One click fixes the plan. The new estimate is written back into Jira, under my name." |
| 2:10-2:50 | Create "Rate limiter middleware", backend, 2h. Drag it to In Progress: refused. Show the message. Recount, drag again: it moves. | "Advice can be ignored, so the warning can also be a rule. With the Estimate Guard workflow rule, this 2-hour ticket can't start. The message names the proof and tells me what to do. I recount, and the gate opens by itself. If the team knows better, they add an override label, and that decision gets graded too." |
| 2:50-3:20 | Log time on Webhooks endpoint, move it to Done. Back to the Estimate Guard tab, scroll to Receipts: "warned, right". | "When the work is done, Estimate Guard checks itself. We warned on this ticket, and the warning was right. Over time the team sees how often its warnings are correct, so they know when to trust it." |
| 3:20-3:40 | Back to the top of the tab, or a closing slide | "Estimate Guard is built on Forge with UI Kit, a workflow rule and a trigger. It reads Jira only through each user's own permissions, needs no external servers or AI, and loads demo data in one click so you can try it in minutes. Catch the bad estimate before it becomes a late sprint." |

**Tips that make it convincing**
- Click a cited ticket on camera to prove it is real.
- Show the refusal message long enough to read it (pause 3 seconds).
- Say the numbers out loud while pointing at them.
