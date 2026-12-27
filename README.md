# HireTrack AI

An automated job-matching assistant built with n8n. Every morning it collects new Canadian and remote jobs, scores each one against my CV with AI, and emails me the five best matches.

![Job Matcher workflow](screenshots/job-matcher.png)

## Why I built it

Reading dozens of job posts a day to find the few that fit is slow. HireTrack does the first pass: it gives each job a score, a short reason, and the skills I am missing.

## How it works

```mermaid
flowchart LR
  A[Company job boards] --> B[Job Collector]
  B --> C[(jobs table)]
  D[CV in PDF] --> E[CV Reader]
  E --> F[(profiles table)]
  C --> G[Job Matcher]
  F --> G
  G --> H[Top 5 email]
```

| Workflow | What it does | Runs |
|---|---|---|
| **Job Collector** | Gets jobs from public Greenhouse job boards, keeps Canadian and remote roles, and saves them without duplicates | Daily, 9:30 AM |
| **CV Reader** | Turns a CV in PDF into structured data with AI | When a CV is uploaded |
| **Job Matcher** | Scores up to 10 new jobs per run, saves the results, and emails the top 5 unsent matches | Daily, 10:00 AM |

## Features

- Match score from 0 to 100, with a reason and missing skills
- Skips senior and management titles before scoring, to save AI calls
- Emails only jobs that score 40 or higher, and never sends the same job twice
- The workflows share data only through the database, so each can be changed on its own

![Email example](screenshots/email.png)

## Results

- First full run: collected 116 jobs from 11 companies' Greenhouse boards
- Filtered out senior and management roles before scoring, so the AI only scored jobs worth a look
- Scored each job from 0 to 100, with a reason and the skills missing
- Emailed the top matches every morning, with the best score at 65 on the first day

## Built with

n8n, Google Gemini, Supabase (PostgreSQL), JavaScript, SQL, Gmail SMTP, Greenhouse Job Board API

## Run it yourself

You need Node.js, a Supabase project, a Gemini API key, and a Gmail account with an App Password.

1. Run `schema.sql` in the Supabase SQL Editor.
2. Start n8n with `npx n8n` and open `http://localhost:5678`.
3. In n8n, import the three files from the `workflows` folder.
4. Add your own Postgres, Gemini and SMTP credentials to the nodes.
5. In **Send Email**, set your own From and To addresses.
6. Upload your CV through the CV Reader form.
7. Run Job Collector, then Job Matcher. Publish both to turn on the schedule.

To follow other companies, edit the list in the **Companies** node. Use the name that appears in the company's Greenhouse URL.

## Limits

- It reads Greenhouse job boards only.
- When n8n runs on a laptop, the schedule works only while the laptop is on.
- AI scores are a guide. I still read each job before applying.

## Next steps

- Support more job boards
- Track applications and their status
- Test the AI scores against my own ratings

## Author

Iqra Ahmed, AI engineer, Regina, Canada
