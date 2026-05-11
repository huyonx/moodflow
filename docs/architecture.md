# MoodFlow Architecture

## Overview
MoodFlow is a personal mood tracking and journaling web app. Users open the page in a browser (phone or desktop), log moods and journal entries, and the backend stores and analyzes everything.

## Architecture Diagram
```
┌─────────────────────────────────────────────────────┐
│           Browser (Mobile / Desktop)                 │
│  ┌──────────┐  ┌──────────┐  ┌──────────────────┐  │
│  │ Mood Log │  │ Journal  │  │ Charts & Trends  │  │
│  └────┬─────┘  └────┬─────┘  └────────┬─────────┘  │
│       └──────────┬──┘                 │              │
│                  ▼                     │              │
│          ┌──────────────┐             │              │
│          │  index.html  │◄────────────┘              │
│          │  (SPA, JS)   │                           │
│          └──────┬───────┘                           │
└─────────────────┼───────────────────────────────────┘
                  │ HTTP (same origin)
                  ▼
┌─────────────────────────────────────────────────────┐
│              Backend (Python / FastAPI)              │
│  ┌──────────┐  ┌──────────┐  ┌──────────────────┐  │
│  │ REST API │  │ SQLite   │  │ Mood Analyzer    │  │
│  │ (serve   │  │ (data)   │  │ (stats/trends)   │  │
│  │  frontend)│  │          │  │                  │  │
│  └──────────┘  └──────────┘  └──────────────────┘  │
└─────────────────────────────────────────────────────┘
                          │
                          ▼
┌─────────────────────────────────────────────────────┐
│              Report Generation (CLI)                 │
│  ┌──────────┐  ┌──────────┐  ┌──────────────────┐  │
│  │ pandas   │  │ matplotlib│ │ python-docx      │  │
│  └──────────┘  └──────────┘  └──────────────────┘  │
└─────────────────────────────────────────────────────┘
```

## Data Flow
1. User opens http://localhost:8000 in browser
2. Backend serves index.html (static file)
3. User logs moods / writes journals → JS calls backend API
4. Backend stores in SQLite, returns results
5. CLI scripts generate charts + Word documents directly from the database

## Key Design Decisions
- **Single origin**: Backend serves both API and frontend, no CORS complexity
- **SPA (Single Page App)**: Pure HTML/CSS/JS, no framework, zero build step
- **Mobile-first CSS**: Adapts to phone and desktop screens automatically
- **SQLite**: Zero-config, good enough for single-user data
- **python-docx**: Programmatic Word document generation for reports
