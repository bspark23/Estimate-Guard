# Estimate Guard for Jira: demo video script (about 3 minutes)

Target length: 3:00. Hard limit: 5:00.
Record on the demo site with the app installed and the gate added to the In Progress transition.

---

## Before recording (one time)

1. Space settings > Work types > Task > Edit workflow > select In Progress > Add rule > "Estimate Guard - estimate is evidence-backed" > Update workflow.
2. Load demo history on an empty space, or use a space that already has finished tickets with estimates and logged time.
3. Close other tabs, hide bookmarks, zoom the browser to 110%, turn on Do Not Disturb.
4. Record with Win+G or OBS. Speak slowly. Re-record any scene that goes wrong and join the clips.

---

## 0:00 to 0:20: the problem

**Screen:** Jira board.

> Software teams underestimate the same kind of work again and again. A ticket planned at three hours takes eight, the sprint slips, and nobody connects it to the last ten times it happened. Jira already holds the evidence, the estimate and the time logged. It just never shows them to you while you are estimating.

## 0:20 to 0:40: what Estimate Guard is

**Screen:** title card "Estimate Guard for Jira", then the Estimate Guard tab in the space.

> Estimate Guard is a Forge app. It reads your team's finished tickets, compares each estimate with the time really spent, and uses that history to check new estimates. It does this inside Jira, with no outside AI service and no paid API.

## 0:40 to 1:10: the accuracy page

**Screen:** click the Estimate Guard tab. Point at the four boxes, then the "Where we underestimate" table.

> This page compares plan with reality for every label and issue type. Backend work here runs about two and a half times its estimate. Frontend is accurate. The boxes show the unplanned hours, the share of our warnings that were right, and the silent overruns we missed.

## 1:10 to 1:50: the warning

**Screen:** Create a ticket: summary "Rate limiter middleware", label backend, Original estimate 2h. Open it. Click the Estimate Guard icon. Click one of the tickets listed under "Why we say so".

> Now I plan a new backend ticket and estimate two hours. The panel finds similar finished tickets by label, issue type, and wording. It says the plan should be nearer six to nine hours, and it lists the tickets it used. Each one is a real Jira link, so anyone can check the numbers.

## 1:50 to 2:10: the gate

**Screen:** close the ticket. On the board, drag it from To Do to In Progress. Hold the red message on screen for three seconds.

> If I ignore the warning and try to start, the board refuses. The message names the tickets and gives the minimum estimate. The gate only blocks on strong evidence: at least four comparable tickets, logged time, and a severe overrun. If anything fails, the move goes through, so a bug in the app can never lock a team out of its board.

## 2:10 to 2:30: the fix

**Screen:** open the panel, click Recount. Show the estimate field change and the panel turn green. Drag the ticket to In Progress again. It moves.

> One click updates the Original estimate, as me, so the change shows in the ticket history. The gate opens because the estimate now matches the evidence. If the team knows better, they can add the label estimate-override to start anyway, and that choice gets graded too.

## 2:30 to 2:50: proof

**Screen:** move the ticket to Done. Show the receipt comment on the ticket. Go back to the Estimate Guard tab and point at the Receipts table, row marked "warned, right".

> When the ticket reaches Done, Estimate Guard posts a receipt. It records what we planned, what actually happened, and whether we had warned. The project page grades every warning this way, so the team can see how far to trust it.

## 2:50 to 3:00: close

**Screen:** Estimate Guard tab, or a closing card.

> Estimate Guard for Jira. It turns your team's own history into a warning before the work starts, and it checks itself afterwards.

---

## After recording

1. Upload to YouTube as **Public**.
2. Title: "Estimate Guard for Jira - Codegeist 2026".
3. Paste the link into `submission/DEVPOST.md` and the Devpost form.
