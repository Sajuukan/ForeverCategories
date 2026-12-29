# ============================================================================
# ForeverCategories
# tools/gen_itemuses.py
#
# Rebuilds ItemUses.lua from the game's recipe tables. Not shipped in the
# addon (see .pkgmeta).
#
# Inputs:
#   - wago.tools CSVs for the WoW Forever build (NOT retail):
#       SkillLine.<build>.csv
#       SkillLineAbility.<build>.csv
#       SpellReagents.<build>.csv
#   - items.csv from wow-forever-kb (https://github.com/gBlaku/wow-forever-kb)
#
# Usage:
#   python3 gen_itemuses.py <csv folder> <build> <items.csv> <ItemUses.lua>
#
# The existing ItemUses.lua is read first: items already listed keep their
# tier (B, F or R). New items get "R" and are printed so the tier can be
# checked by hand. Items, and the build in the header, are rewritten.
#
# Rules: Poisons is left out. Only trade goods and reagents are listed, plus
# bandages that are an ingredient in a First Aid recipe.
# ============================================================================

import collections
import csv
import re
import sys

PROFESSIONS = {
    129: "First Aid",
    164: "Blacksmithing",
    165: "Leatherworking",
    171: "Alchemy",
    182: "Herbalism",
    185: "Cooking",
    186: "Mining",
    197: "Tailoring",
    202: "Engineering",
    333: "Enchanting",
    356: "Fishing",
    393: "Skinning",
}


# ============================================================================
# Reading
# ============================================================================

def read_table(
    folder,
    name,
    build
):
    path = "%s/%s.%s.csv" % (folder, name, build)

    with open(path, encoding="utf-8-sig") as f:
        return list(csv.DictReader(f))


def read_items(path):
    with open(path, encoding="utf-8-sig") as f:
        return {int(r["id"]): r for r in csv.DictReader(f)}


def read_current(path):
    with open(path, encoding="utf-8") as f:
        text = f.read()

    tiers = {
        int(m.group(1)): m.group(2)
        for m in re.finditer(r'\n    \[(\d+)\] = \{ "(\w)", ', text)
    }

    return text, tiers


# ============================================================================
# Building
# ============================================================================

def collect_uses(
    folder,
    build
):
    # Game build sanity check: Forever's SkillLine has no expansion lines.
    names = {r["DisplayName_lang"] for r in read_table(folder, "SkillLine", build)}

    if any(n.startswith("Midnight ") or n.startswith("Khaz Algar ") for n in names):
        sys.exit("These tables are from retail WoW, not WoW Forever.")

    spell_professions = collections.defaultdict(set)

    for row in read_table(folder, "SkillLineAbility", build):
        skill = int(row["SkillLine"])

        if skill in PROFESSIONS:
            spell_professions[int(row["Spell"])].add(PROFESSIONS[skill])

    uses = collections.defaultdict(lambda: collections.defaultdict(set))

    for row in read_table(folder, "SpellReagents", build):
        spell = int(row["SpellID"])

        if spell not in spell_professions:
            continue

        for i in range(8):
            item = int(row["Reagent_%d" % i])

            if item > 0:
                for profession in spell_professions[spell]:
                    uses[item][profession].add(spell)

    return uses


def is_listed(
    item,
    professions
):
    if not item:
        return False

    cls = item["item_class"]
    sub = item["subclass"]

    return (
        cls == "Trade Goods"
        or cls == "Reagent"
        or (cls == "Miscellaneous" and sub == "Reagent")
        or (cls == "Consumable" and sub == "Bandages" and "First Aid" in professions)
    )


# ============================================================================
# Writing
# ============================================================================

def main():
    if len(sys.argv) != 5:
        sys.exit(__doc__ or "usage: gen_itemuses.py <folder> <build> <items.csv> <ItemUses.lua>")

    folder, build, items_path, lua_path = sys.argv[1:5]

    uses = collect_uses(
        folder,
        build
    )
    items = read_items(items_path)
    text, tiers = read_current(lua_path)

    lines = []

    for item_id in sorted(uses):
        professions = uses[item_id]
        item = items.get(item_id)

        if not is_listed(item, professions):
            continue

        counts = sorted(
            ((p, len(s)) for p, s in professions.items()),
            key=lambda x: (-x[1], x[0])
        )

        tier = tiers.get(item_id)

        if tier is None:
            tier = "R"
            print("new (tier R, check it): %d %s" % (item_id, item["name"]))

        lines.append(
            '    [%d] = { "%s", { %s } }, -- %s' % (
                item_id,
                tier,
                ", ".join('["%s"] = %d' % c for c in counts),
                item["name"],
            )
        )

    head, rest = text.split("FC.ItemUses = {\n", 1)
    tail = rest[rest.rindex("\n}"):]
    head = re.sub(r"build \d+\.\d+\.\d+\.\d+", "build " + build, head, count=1)

    with open(lua_path, "w", encoding="utf-8") as f:
        f.write(head + "FC.ItemUses = {\n\n" + "\n".join(lines) + tail)

    print("%d items written" % len(lines))


if __name__ == "__main__":
    main()
