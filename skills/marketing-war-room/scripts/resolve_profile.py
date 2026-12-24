#!/usr/bin/env python3
"""Resolve active Marketing War Room config, brand profile, and custom overrides."""

from __future__ import annotations

import json
import os
import tomllib
from pathlib import Path


def find_project_root(start: Path) -> Path | None:
    cur = start.resolve()
    for parent in [cur, *cur.parents]:
        if (parent / "_mwr").is_dir():
            return parent
    return None


def load_toml(path: Path) -> dict:
    if not path.is_file():
        return {}
    with path.open("rb") as f:
        return tomllib.load(f)


def resolve_brand_context(cwd: Path) -> dict:
    brand_info: dict = {"active_slug": None, "profile_path": None, "product_marketing_md": None}
    active_file = Path.home() / ".claude-marketing" / "brands" / "_active-brand.json"
    if active_file.is_file():
        try:
            data = json.loads(active_file.read_text(encoding="utf-8"))
            slug = data.get("active_brand") or data.get("slug")
            if slug:
                brand_info["active_slug"] = slug
                prof = active_file.parent / slug / "profile.json"
                if prof.is_file():
                    brand_info["profile_path"] = str(prof)
        except Exception:
            pass

    for candidate in [
        cwd / ".agents" / "product-marketing.md",
        cwd / ".claude" / "product-marketing.md",
        cwd / "product-marketing-context.md",
    ]:
        if candidate.is_file():
            brand_info["product_marketing_md"] = str(candidate)
            break
    return brand_info


def main() -> None:
    cwd = Path(os.getcwd())
    project_root = find_project_root(cwd)
    config: dict = {"default_squad": "core", "party_mode": "session"}

    if project_root:
        mwr_dir = project_root / "_mwr"
        for layer in [
            mwr_dir / "config.toml",
            mwr_dir / "custom" / "mwr-party.toml",
            mwr_dir / "custom" / "mwr-party.user.toml",
        ]:
            loaded = load_toml(layer)
            if "workflow" in loaded and isinstance(loaded["workflow"], dict):
                for k, v in loaded["workflow"].items():
                    if v is not None:
                        config[k] = v
            for k, v in loaded.items():
                if k != "workflow" and v is not None:
                    config[k] = v

    result = {
        "project_root": str(project_root) if project_root else None,
        "config": config,
        "brand": resolve_brand_context(cwd),
    }
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
