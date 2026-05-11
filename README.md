# MoodFlow

A personal mood tracking and journaling web app.

## Features

- **Mood Logging**: Record your mood (1-5) with energy level and tags
- **Journal**: Write daily journal entries
- **Trends**: Visualize mood distribution, weekly view, and analysis
- **Reports**: Generate weekly/monthly mood reports as Word documents
- **Export**: Export data as CSV or JSON

## Quick Start

```bash
cd backend
pip install -r requirements.txt --break-system-packages
uvicorn main:app --reload
```

Open http://127.0.0.1:8000 in your browser (mobile-friendly).

## Generate a Report

```bash
cd scripts
python generate_report.py --period weekly
```
