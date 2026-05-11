# MoodFlow Architecture

## Overview
MoodFlow is a personal mood tracking and journaling application with an iOS frontend, Python backend, and analysis/report generation toolchain.

## Architecture Diagram
```
┌─────────────────────────────────────────────────────┐
│                    iOS App (SwiftUI)                 │
│  ┌──────────┐  ┌──────────┐  ┌──────────────────┐  │
│  │ Mood Log │  │ Journal  │  │ Charts & Trends  │  │
│  └────┬─────┘  └────┬─────┘  └────────┬─────────┘  │
│       └──────────┬──┘                 │              │
│                  ▼                     │              │
│          ┌──────────────┐             │              │
│          │  SwiftData   │◄────────────┘              │
│          │  (Local DB)  │                           │
│          └──────┬───────┘                           │
└─────────────────┼───────────────────────────────────┘
                  │ Sync (optional)
                  ▼
┌─────────────────────────────────────────────────────┐
│              Backend (Python / FastAPI)              │
│  ┌──────────┐  ┌──────────┐  ┌──────────────────┐  │
│  │ REST API │  │ SQLite   │  │ Mood Analyzer    │  │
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
1. User logs mood/journal on iOS App → stored in local SwiftData
2. Optional: Sync button pushes data to Backend API
3. Backend stores in SQLite, runs analysis
4. CLI scripts generate charts + Word documents from backend data

## Key Design Decisions
- **SwiftData**: Native iOS persistence, no server dependency for basic use
- **FastAPI**: Modern Python API with automatic OpenAPI docs at `/docs`
- **SQLite**: Zero-config, good enough for single-user data
- **python-docx**: Programmatic Word document generation for reports
