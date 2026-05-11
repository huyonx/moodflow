# MoodFlow

A personal mood tracking and journaling application.

## Features

- **iOS App**: Daily mood logging with journal entries, charts, and trends
- **Backend API**: Sync data, generate reports, analyze patterns
- **Reports**: Weekly/monthly mood reports as PDF or DOCX
- **Data Export**: Full data export for personal analysis

## Quick Start

### iOS App
```bash
cd ios/MoodFlow
open MoodFlow.xcodeproj
```

### Backend
```bash
cd backend
pip install -r requirements.txt
uvicorn main:app --reload
```

### Generate Report
```bash
cd scripts
python generate_report.py
```
