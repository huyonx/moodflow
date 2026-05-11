"""MoodFlow Backend API"""
from datetime import datetime, date, timedelta
from pathlib import Path
from typing import Optional

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles
from pydantic import BaseModel
from dateutil import parser

from database import MoodDB, JournalDB
from analysis import MoodAnalyzer

app = FastAPI(title="MoodFlow API", version="1.0.0")
app.add_middleware(CORSMiddleware, allow_origins=["*"], allow_methods=["*"], allow_headers=["*"])
mood_db = MoodDB()
journal_db = JournalDB()
analyzer = MoodAnalyzer()


# ─── Schemas ────────────────────────────────────────────────────────

class MoodCreate(BaseModel):
    id: str
    date: str  # ISO 8601
    moodLevel: int
    energyLevel: int
    tags: list[str] = []

class MoodResponse(BaseModel):
    id: str
    date: str
    moodLevel: int
    energyLevel: int
    tags: list[str]

class JournalCreate(BaseModel):
    id: str
    date: str
    title: str
    content: str
    moodRef: Optional[str] = None

class JournalResponse(BaseModel):
    id: str
    date: str
    title: str
    content: str
    moodRef: Optional[str] = None

class ReportRequest(BaseModel):
    startDate: str
    endDate: str
    format: str = "summary"  # summary | detailed


# ─── Routes ─────────────────────────────────────────────────────────

@app.get("/api/health")
def health():
    return {"status": "ok", "timestamp": datetime.now().isoformat()}


# ─── Moods ─────────────────────────────────────────────────────────

@app.post("/api/moods")
def create_mood(mood: MoodCreate):
    mood_db.insert(mood)
    return {"status": "created", "id": mood.id}

@app.put("/api/moods/{mood_id}")
def update_mood(mood_id: str, mood: MoodCreate):
    success = mood_db.update(mood_id, mood.moodLevel, mood.energyLevel, mood.tags)
    if not success:
        raise HTTPException(status_code=404, detail="Mood entry not found")
    return {"status": "updated", "id": mood_id}

@app.get("/api/moods")
def list_moods(start: Optional[str] = None, end: Optional[str] = None):
    return mood_db.list(start_date=start, end_date=end)

@app.get("/api/moods/stats")
def mood_stats(start: Optional[str] = None, end: Optional[str] = None):
    entries = mood_db.list(start_date=start, end_date=end)
    return analyzer.summarize(entries)


# ─── Journal ────────────────────────────────────────────────────────

@app.post("/api/journal")
def create_journal(entry: JournalCreate):
    journal_db.insert(entry)
    return {"status": "created", "id": entry.id}

@app.get("/api/journal")
def list_journal(start: Optional[str] = None, end: Optional[str] = None):
    return journal_db.list(start_date=start, end_date=end)


# ─── Reports ───────────────────────────────────────────────────────

@app.post("/api/reports/mood")
def generate_report(req: ReportRequest):
    moods = mood_db.list(start_date=req.startDate, end_date=req.endDate)
    journals = journal_db.list(start_date=req.startDate, end_date=req.endDate)

    return {
        "period": {"start": req.startDate, "end": req.endDate},
        "summary": analyzer.summarize(moods),
        "entryCount": len(moods),
        "journalCount": len(journals),
    }


# ─── Serve Frontend ─────────────────────────────────────────────────

frontend_dir = Path(__file_