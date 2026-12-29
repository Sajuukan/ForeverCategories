# ForeverCategories Changelog

Shared library for Mailbox Forever and Bank-it Forever. Version is `1.0.<MINOR>`.

## 1.0.6-beta-2

- **Item uses** rebuilt from the live build (1.60.1.71619):
  - Six new materials: Peculiar Fungus (Alchemy), Incendius' Fury (Blacksmithing), Scholomance Ritual Candle (Enchanting), Radiant Power Crystal (Engineering), Smoldering Hide of the Beast (Leatherworking) and Hexxed Cloth (Tailoring).
  - Torbernite and Marefoil are no longer Engineering materials; Torbernite now counts as an Enchanting material.
  - 26 other items have updated recipe counts, with no change to where they sort.
- The generator that builds `ItemUses.lua` is kept in `tools/` (not shipped).

## 1.0.6-beta-1

- **Library books:** the 40 WoW Forever library books (Defensive Magics 101, Crimes Against Anatomy and the rest) are now Ignored. The game labels them as reagents, so they showed up in `/mf unknown`; they are never mailed or banked.

## 1.0.5

- **Item uses:** new `ItemUses.lua`, generated from the game's recipe tables (build 1.60.1.71139), lists 430 trade goods and reagents with their tier and the professions whose recipes use them. New calls: `GetItemTier`, `GetItemUses`, `GetItemMainProfession` (60% of recipes or more).
- **Per-addon overrides:** `FC:GetView(db)` gives one addon's view. An addon can turn sharing off (`view:SetShareOverrides(false)`) to keep its own overrides; the choice is saved in that addon's data. Sharing stays on by default, so nothing changes until an addon offers the switch.
- New type `FIRST_AID` and profession keys (`FC.PROFESSION`).
- Every older call works as before. No cache rebuild.

## 1.0.4

- Now its own addon folder. Mailbox Forever and Bank-it Forever list it under `## Dependencies` and include it in their zips.
- Ore / Bar / Stone name rules only apply to Metal & Stone (7|7) items, so sharpening stones, weightstones and other finished products are no longer sorted as Stone or Bars.
- Incendicite Ore and Indurium Ore added to the curated Ore list.
- Cache version 8 (caches rebuild once).

## 1.0.3

- Subtypes (`GetItemSubtype`, `IsTypeOverridden`) for Bank-it Forever's buttons.
- Several hosts: overrides are kept in every host and merged at login (newest change wins); unknown tracking is per host.

## 1.0.2

- First release inside Mailbox Forever 2.0.0-beta-1.
