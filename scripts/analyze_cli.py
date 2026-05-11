"""
MoodFlow CLI Analyzer
Quick analysis and insights from the command line.

Usage:
    python analyze_cli.py stats
    python analyze_cli.py trend --days 14
    python analyze_cli.py export --format csv
"""
import argparse
import csv
import json
import sys
from datetime import datetime, timedelta
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent.parent / "backend"))
from database import MoodDB
from analysis import MoodAnalyzer


def cmd_stats(args):
    """Show summary statistics."""
    db = MoodDB()
    entries = db.list()
    analyzer = MoodAnalyzer()
    stats = analyzer.summarize(entries)

    print("\n=== MoodFlow Stats ===\n")
    print(f"Total entries: {stats['totalEntries']}")
    print(f"Average mood:  {stats['averageMood'] or 'N/A'} / 5")
    print(f"Average energy: {stats['averageEnergy'] or 'N/A'} / 5")
    print(f"Trend:         {stats['trend']}")
    print(f"\nMood Distribution:")
    for level, info in sorted(stats.get("moodDistribution", {}).items()):
        print(f"  Level {level}: {info['count']} ({info['percentage']}%)")
    if stats.get("topTags"):
        print(f"\nTop Tags:")
        for t in stats["topTags"][:5]:
            print(f"  #{t['tag']}: {t['count']}x")


def cmd_trend(args):
    """Show recent trend data."""
    db = MoodDB()
    since = (datetime.now() - timedelta(days=args.days)).isoformat()
    entries = db.list(start_date=since)

    if not entries:
        print("No entries in this period.")
        return

    print(f"\n=== Trend (last {args.days} days) ===\n")
    for e in sorted(entries, key=lambda x: x["date"]):
        date = e["date"][:10]
        mood = e["mood_level"]
        energy = e["energy_level"]
        bar = "▓" * mood + "░" * (5 - mood)
        print(f"{date}  Mood: {mood} {bar}  Energy: {energy}")


def cmd_export(args):
    """Export data to CSV or JSON."""
    db = MoodDB()
    entries = db.list()
    output_dir = Path(__file__).parent.parent / "docs"
    output_dir.mkdir(exist_ok=True)

    if args.format == "csv":
        path = output_dir / "mood_export.csv"
        with open(path, "w", newline="") as f:
            writer = csv.DictWriter(f, fieldnames=["id", "date", "mood_level", "energy_level", "tags"])
            writer.writeheader()
            for e in entries:
                writer.writerow(e)
        print(f"Exported {len(entries)} entries to {path}")

    elif args.format == "json":
        path = output_dir / "mood_export.json"
        with open(path, "w") as f:
            json.dump(entries, f, indent=2, default=str)
        print(f"Exported {len(entries)} entries to {path}")


def main():
    parser = argparse.ArgumentParser(description="MoodFlow CLI Analyzer")
    subparsers = parser.add_subparsers(dest="command")

    # stats
    subparsers.add_parser("stats", help="Show summary statistics")

    # trend
    trend_parser = subparsers.add_parser("trend", help="Show recent trend")
    trend_parser.add_argument("--days", type=int, default=7)

    # export
    export_parser = subparsers.add_parser("export", help="Export data")
    export_parser.add_argument("--format", choices=["csv", "json"], default="csv")

    args = parser.parse_args()
    if args.command == "stats":
        cmd_stats(args)
    elif args.command == "trend":
        cmd_trend(args)
    elif args.command == "export":
        cmd_export(args)
    else:
        parser.print_help()


if __name__ == "__main__":
    main()
