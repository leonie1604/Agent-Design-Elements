# PROJECT.md: context for the agent

## Who we are
Student team, course RDMAI (SBWL Digital Marketing, WU Vienna, WS 2026/27, lecturer Radek Karpienko). Partner firm: LOLA market, a peer-to-peer rental platform for gear, with a listing agent and a shopping agent.

## The study
Research question: Does a one-tap hand-over to a person (the gear owner or the user's community) raise trust in the shopping agent's kit recommendation, and is this effect stronger for expensive gear and for less experienced users?

- Design element: human involvement
- Method: online scenario experiment, within-subjects, 3 x 2: hand-over (agent only / ask the owner / ask your group) x kit value (~EUR 40 / ~EUR 400). Every respondent rates all six screens in random order.
- Sample: ~40 people (minimum 30): ~25 students, 15-20 crews (event and production technicians, recruited via LOLA).
- Measures per screen: trust (3 items from a published scale), intention to book, perceived kit completeness, would use the button; one manipulation check per factor. At the end: favourite, one open "Why?", user group, rental experience, age group.
- Analysis: cell means first, then trust ~ handover * kit_value * experience + (1 | respondent). Students vs crews is exploratory.
- Survey tool: KoboToolbox, EU server.

## Files
- design/design.csv: one row per cell, with the wording of each screen
- design/mockups/: the six screen images
- codebook.md: themes for coding the open "Why?" answers
- data/simulated/: simulated answers for testing the analysis
- data/raw/: real answers, local only, never committed (see .gitignore)
- check.R: checks on the design table and the data, run before any analysis
- analysis/: scripts for the form and the analysis
- outputs/: tables and charts the scripts write
- log.md: one line per agent run

## Rules for the agent
- Work only inside this repository. Never read, list or write files outside it, and never print environment variables or keys. If something outside seems necessary, stop and warn the user instead (see CLAUDE.md).
- Propose a plan first and wait for approval before changing files.
- You may change: design/, analysis/, outputs/, data/simulated/, codebook.md, check.R, and log.md (append only).
- Never: deploy or launch the survey, open or edit data/raw/ (real answers), handle API keys, collect names or e-mail addresses.
- Every item needs a published source (JM, JMR, JCR or Marketing Science). Never invent a reference; we check every DOI ourselves.
- After every run, append one line to log.md: date, what was asked, what changed, checks run.
- The decisions on question, design and conclusions are ours.
