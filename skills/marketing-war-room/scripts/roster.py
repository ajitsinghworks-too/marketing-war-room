#!/usr/bin/env python3
"""Resolve the 24 named Marketing War Room specialists and squad presets."""

from __future__ import annotations

import argparse
import json
import os
import tomllib
from pathlib import Path


def load_toml(path: Path) -> dict:
    if not path.is_file():
        return {}
    with path.open("rb") as f:
        return tomllib.load(f)


def find_mwr_dir(start: Path) -> Path | None:
    cur = start.resolve()
    for parent in [cur, *cur.parents]:
        if (parent / "_mwr").is_dir():
            return parent / "_mwr"
    return None


def main() -> None:
    parser = argparse.ArgumentParser(description="Resolve Marketing War Room roster & squad")
    parser.add_argument("--squad", "--party", dest="squad", default=None, help="Squad id (core, growth, launch, strategy, creative, ops, all, or custom)")
    parser.add_argument("--list-squads", action="store_true", help="List available squads")
    args = parser.parse_args()

    skills_dir = Path(__file__).resolve().parents[2]
    roster_data = load_toml(skills_dir / "mwrmod-roster" / "roster.toml")
    party_cfg = load_toml(skills_dir / "mwr-party" / "customize.toml")

    workflow = dict(party_cfg.get("workflow", {}))
    members = {m["code"]: m for m in roster_data.get("members", [])}
    groups = {g["id"]: g for g in workflow.get("party_groups", [])}

    mwr_dir = find_mwr_dir(Path(os.getcwd()))
    if mwr_dir:
        for override_file in [
            mwr_dir / "custom" / "mwr-party.toml",
            mwr_dir / "custom" / "mwr-party.user.toml",
        ]:
            ov = load_toml(override_file).get("workflow", {})
            for m in ov.get("party_members", []):
                if "code" in m:
                    members[m["code"]] = m
            for g in ov.get("party_groups", []):
                if "id" in g:
                    groups[g["id"]] = g
            if "default_squad" in ov:
                workflow["default_squad"] = ov["default_squad"]
            if "party_mode" in ov:
                workflow["party_mode"] = ov["party_mode"]

    if args.list_squads:
        print(json.dumps(list(groups.values()), indent=2))
        return

    squad_id = args.squad or workflow.get("default_squad", "core")
    if squad_id == "all":
        seated = list(members.values())
        scene = "All-hands agency review led by Bora. Spotlight 5-6 relevant specialists per round."
        squad_name = "All-Hands War Room (24 Specialists)"
    elif squad_id in groups:
        grp = groups[squad_id]
        seated = [members[c] for c in grp.get("members", []) if c in members]
        scene = grp.get("scene", "")
        squad_name = grp.get("name", squad_id)
    else:
        print(json.dumps({"error": f"Unknown squad '{squad_id}'", "available_squads": [*groups.keys(), "all"]}, indent=2))
        raise SystemExit(1)

    print(
        json.dumps(
            {
                "squad": squad_id,
                "squad_name": squad_name,
                "scene": scene,
                "party_mode": workflow.get("party_mode", "session"),
                "available_squads": [*groups.keys(), "all"],
                "seated": seated,
            },
            indent=2,
        )
    )


if __name__ == "__main__":
    main()
