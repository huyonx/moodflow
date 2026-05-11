# MoodFlow API Documentation

Base URL: `http://localhost:8000`

## Health Check
```
GET /api/health
```
Response: `{"status": "ok", "timestamp": "..."}`

## Moods

### Create Mood Entry
```
POST /api/moods
```
Body:
```json
{
  "id": "uuid-string",
  "date": "2024-01-15T10:30:00Z",
  "moodLevel": 4,
  "energyLevel": 3,
  "tags": ["work", "exercise"]
}
```

### List Moods
```
GET /api/moods?start=2024-01-01&end=2024-01-31
```

### Get Mood Stats
```
GET /api/moods/stats?start=2024-01-01&end=2024-01-31
```

## Journal

### Create Journal Entry
```
POST /api/journal
```

### List Journal Entries
```
GET /api/journal?start=2024-01-01&end=2024-01-31
```

## Reports

### Generate Mood Report
```
POST /api/reports/mood
```
Body:
```json
{
  "startDate": "2024-01-01",
  "endDate": "2024-01-31",
  "format": "summary"
}
```
