"""Mood data analysis utilities."""
from collections import Counter
from datetime import datetime


class MoodAnalyzer:
    """Analyzes mood data and generates insights."""

    @staticmethod
    def summarize(entries: list[dict]) -> dict:
        if not entries:
            return {
                "totalEntries": 0,
                "averageMood": None,
                "averageEnergy": None,
                "moodDistribution": {},
                "topTags": [],
                "trend": "insufficient_data",
            }

        mood_values = [e["mood_level"] for e in entries]
        energy_values = [e["energy_level"] for e in entries]
        all_tags = []
        for e in entries:
            all_tags.extend(e.get("tags", []))

        mood_dist = Counter(mood_values)
        tag_dist = Counter(all_tags)

        avg_mood = sum(mood_values) / len(mood_values)
        avg_energy = sum(energy_values) / len(energy_values)

        # Simple trend: compare first half to second half
        mid = len(mood_values) // 2
        first_half = sum(mood_values[:mid]) / mid if mid > 0 else avg_mood
        second_half = sum(mood_values[mid:]) / (len(mood_values) - mid) if (len(mood_values) - mid) > 0 else avg_mood

        if second_half > first_half + 0.3:
            trend = "improving"
        elif second_half < first_half - 0.3:
            trend = "declining"
        else:
            trend = "stable"

        return {
            "totalEntries": len(entries),
            "averageMood": round(avg_mood, 2),
            "averageEnergy": round(avg_energy, 2),
            "moodDistribution": {
                str(k): {
                    "count": v,
                    "percentage": round(v / len(entries) * 100, 1),
                }
                for k, v in sorted(mood_dist.items())
            },
            "topTags": [{"tag": t, "count": c} for t, c in tag_dist.most_common(10)],
            "trend": trend,
        }
