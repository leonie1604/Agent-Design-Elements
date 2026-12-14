# Brief 01 (v1): cell means and model on simulated data

Context: read PROJECT.md and CLAUDE.md first.

Goal: write analysis/01_cell_means.R. It reads data/simulated/simulated_answers.csv, writes a table of the six cells (hand-over x kit value: n, mean trust, SD) to outputs/cell_means.csv, a bar chart of mean trust per cell to outputs/trust_by_cell.png, and fits trust ~ handover * kit_value * rental_experience + (1 | respondent) with lme4.

Done when:
- check.R passes before the script runs
- outputs/cell_means.csv has exactly 6 rows and n = 40 in every row
- the script runs top to bottom on a fresh R session without errors
- the model summary is printed, nothing else is interpreted

You may change: analysis/, outputs/, and log.md (append one line).
You may run: check.R only. Do not run analysis/01_cell_means.R: I run it.
Never: open data/raw/, install packages, touch files outside this repository.

Stop: propose a plan first and wait. Stop again after the table, before the model.
