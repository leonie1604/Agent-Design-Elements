# Brief 01 (v2): cell means and model on simulated data

Context: read PROJECT.md and CLAUDE.md first.

Goal: write analysis/01_cell_means.R. It reads data/simulated/simulated_answers.csv, writes a table of the six cells (hand-over x kit value: n, mean trust, SD) to outputs/cell_means.csv, a bar chart of mean trust per cell to outputs/trust_by_cell.png, and fits trust ~ handover * kit_value * rental_experience + (1 | respondent) with lme4.

1. Done when (yes/no, checkable by an outsider):
- outputs/cell_means.csv has exactly 6 rows and n = 40 in every row
- the script runs top to bottom on a fresh R session without errors
- the model summary is printed; nothing is interpreted

2. How you check your own work:
- run check.R before you write anything; it must pass
- recompute one cell mean by hand from the CSV (agent_only / high must be 3.72) and show it next to the table

3. What you may touch:
- change: analysis/, outputs/, and log.md (append one line)
- run: check.R only. Do not run analysis/01_cell_means.R: we run it ourselves.
- never: open data/raw/, install packages, read or write anything outside this repository, send or upload anything

4. What stops you:
- checkpoint 1: after the plan; wait for our OK
- checkpoint 2: after the table, before the model; wait for our OK

5. Where the result goes and who signs off:
- the script in analysis/, the table and chart in outputs/, one line in log.md (date, brief 01 v2, what changed, checks run)
- the team (all group members) reads the table and approves before anything is committed

Ask us clarifying questions until you could write this brief yourself. Propose a plan. Do not execute until we approve.
