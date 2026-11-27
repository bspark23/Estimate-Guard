# Demo video script (target: 3 to 3.5 minutes, limit 5)

## Before you record (one time, about 15 minutes)

Record on **mbatab14b.atlassian.net**. It runs the production version, so there is no "Dev" badge.

1. **Add the gate there:** Space settings > Work types > Task > Edit workflow > click In Progress > Add rule > "Estimate Guard - estimate is evidence-backed" > Update workflow.
2. **Rehearse once, off camera:** create a backend ticket with a 2h estimate, open the panel, Recount, log time, move it to Done. Then the Receipts table already shows a "warned, right" row for the recording.
3. **Clean the screen:** click "Accept all" on the cookie banner, close other tabs, hide the bookmarks bar (Ctrl+Shift+B), zoom the browser to 110% (Ctrl and +), mute notifications (Windows: Focus / Do not disturb).
4. **Recording tool:** press Win+G (Xbox Game Bar) and use the record button, or use OBS. Trim the result in Clipchamp (built into Windows).
5. Practise saying the lines out loud twice. Speak slowly. It is fine to record each scene separately and join them.

---

## Scene 1: the problem (0:00 to 0:25)
**Screen:** the Board in My Kanban Space.

**Say:**
"Software teams underestimate the same work again and again. A three-hour backend ticket takes eight. The sprint slips, and nobody notices that it happened the last ten times too. Jira already has the evidence: every finished ticket has an estimate and the time actually spent. Estimate Guard puts that evidence in front of you before you make the same mistake."

## Scene 2: the dashboard (0:25 to 0:55)
**Screen:** click the **Estimate Guard** tab. Point the mouse at the backend row, then frontend, then the four boxes.

**Say:**
"This is the project's history, calculated live from Jira. For every label and issue type it compares the estimate with the real time. Backend work takes about two and a half times what we plan. Frontend is accurate. These boxes show the unplanned hours, and how often the app's own warnings turned out right."

## Scene 3: the warning (0:55 to 1:35)
**Screen:** click Create. Summary `Rate limiter middleware`, label `backend`, Create. Open it, set Original estimate `2h`. Click the Estimate Guard icon under the title. Scroll slowly through the red panel. Click one of the listed tickets to show it is real, then come back.

**Say:**
"Now I plan a new backend ticket and say two hours. Estimate Guard checks similar finished tickets in this project. It warns me, suggests a realistic estimate, and shows exactly which tickets it is based on. These are real tickets I can open, not made-up numbers."

## Scene 4: the gate (1:35 to 2:10)
**Screen:** close the ticket. On the Board, drag it from To Do to In Progress. Let the red refusal message sit on screen for 3 seconds.

**Say:**
"And if I ignore the warning and try to start anyway, the board refuses. The message names the tickets that prove two hours is not realistic. A team can override this with a label, and that decision is graded too."

## Scene 5: the fix (2:10 to 2:35)
**Screen:** open the ticket, click **Recount** in the panel. Show the panel turn green and the estimate change. Close, drag to In Progress again: it moves.

**Say:**
"One click fixes the estimate. The panel turns green, and now the work can start. The warning didn't just nag. It changed the plan."

## Scene 6: proof (2:35 to 3:05)
**Screen:** Estimate Guard tab, scroll to Receipts. Point at the "warned, right" row.

**Say:**
"When a ticket is done, Estimate Guard records what was planned, what really happened, and what it had said beforehand. This ticket was warned, and the warning was right. Over time the team sees exactly how far to trust it."

## Scene 7: any team can try it (3:05 to 3:20)
**Screen:** optional. A new, empty space showing the "Load demo history" button. Click it, wait, show the filled dashboard.

**Say:**
"On a brand-new site, one click loads a demo history, so anyone can try it in a minute."

## Scene 8: close (3:20 to 3:35)
**Screen:** the dashboard.

**Say:**
"Estimate Guard is built on Forge, runs entirely inside Jira, reads only what each user is allowed to see, and uses no external AI. It turns your team's own history into a decision before the work starts. Estimate Guard: stop making the same bad estimate twice."

---

## After recording
1. Upload to YouTube. Set visibility to **Public** (not Unlisted).
2. Title: `Estimate Guard for Jira - Codegeist 2026`
3. Paste the YouTube link into `submission/DEVPOST.md` and into the Devpost form.
