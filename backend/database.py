"""Simple in-memory + SQLite storage for MoodFlow."""
import json
import sqlite3
from datetime import datetime
from pathlib import Path

DB_PATH = Path(__file__).parent / "moodflow.db"


def get_connection():
    conn = sqlite3.connect(str(DB_PATH))
    conn.row_factory = sqlite3.Row
    return conn


class MoodDB:
    def __init__(self):
        self._init_db()

    def _init_db(self):
        with get_connection() as conn:
            conn.executescript("""
                CREATE TABLE IF NOT EXISTS moods (
                    id TEXT PRIMARY KEY,
                    date TEXT NOT NULL,
                    mood_level INTEGER NOT NULL,
                    energy_level INTEGER NOT NULL,
                    tags TEXT DEFAULT '[]',
                    created_at TEXT DEFAULT (datetime('now'))
                );
                CREATE INDEX IF NOT EXISTS idx_moods_date ON moods(date);
            """)

    def insert(self, mood) -> None:
        with get_connection() as conn:
            conn.execute(
                "INSERT OR REPLACE INTO moods (id, date, mood_level, energy_level, tags) VALUES (?, ?, ?, ?, ?)",
                (mood.id, mood.date, mood.moodLevel, mood.energyLevel, json.dumps(mood.tags)),
            )

    def list(self, start_date: str | None = None, end_date: str | None = None) -> list[dict]:
        query = "SELECT * FROM moods"
        params = []
        conditions = []
        if start_date:
            conditions.append("date >= ?")
            params.append(start_date)
        if end_date:
            conditions.append("date <= ?")
            params.append(end_date)
        if conditions:
            query += " WHERE " + " AND ".join(conditions)
        query += " ORDER BY date DESC"

        with get_connection() as conn:
            rows = conn.execute(query, params).fetchall()
            return [dict(row) | {"tags": json.loads(row["tags"])} for row in rows]


class JournalDB:
    def __init__(self):
        self._init_db()

    def _init_db(self):
        with get_connection() as conn:
            conn.executescript("""
                CREATE TABLE IF NOT EXISTS journal_entries (
                    id TEXT PRIMARY KEY,
                    date TEXT NOT NULL,
                    title TEXT NOT NULL,
                    content TEXT NOT NULL,
                    mood_ref TEXT,
                    created_at TEXT DEFAULT (datetime('now'))
                );
                CREATE INDEX IF NOT EXISTS idx_journal_date ON journal_entries(date);
            """)

    def insert(self, entry) -> None:
        with get_connection() as conn:
            conn.execute(
                "INSERT OR REPLACE INTO journal_entries (id, date, title, content, mood_ref) VALUES (?, ?, ?, ?, ?)",
                (entry.id, entry.date, entry.title, entry.content, entry.moodRef),
            )

    def list(self, start_date: str | None = None, end_date: str | None = None) -> list[dict]:
        query = "SELECT * FROM journal_entries"
        params = []
        conditions = []
        if start_date:
            conditions.append("date >= ?")
            params.append(start_date)
        if end_date:
            conditions.append("date <= ?")
            params.append(end_date)
        if conditions:
            query += " WHERE " + " AND ".join(conditions)
        query += " ORDER BY date DESC"

        with get_connection() as conn:
            return [dict(row) for row in conn.execute(query, params).fetchall()]
