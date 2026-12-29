-- ============================================================================
-- ForeverCategories
-- ItemUses.lua
--
-- GENERATED: do not edit by hand. Built offline from the game's recipe
-- tables (wago.tools SkillLine, SkillLineAbility, SpellReagents, build 1.60.1.71619)
-- and item data (items.csv from https://github.com/gBlaku/wow-forever-kb).
-- Rebuild with tools/gen_itemuses.py.
--
-- FC.ItemUses[itemID] = { tier, { [profession] = recipe count, ... } }
--   tier: "B" base material, "F" refined material, "R" profession reagent
--   Only trade goods and reagents are listed, plus bandages that are an
--   ingredient in a First Aid recipe. Gear, potions, food and quest items
--   used in recipes are left out on purpose: they are never routed.
-- ============================================================================

local addonName, ns = ...

local MAJOR, MINOR = "ForeverCategories-1.0", 6

local FC, loadedMinor = LibStub:GetLibrary(MAJOR, true)

-- Another copy of the library is in use: its own lists apply.

if not FC or loadedMinor ~= MINOR then
    return
end

FC.ItemUses = {

    [723] = { "B", { ["Cooking"] = 1 } }, -- Goretusk Liver
    [729] = { "B", { ["Cooking"] = 1 } }, -- Stringy Vulture Meat
    [730] = { "B", { ["Alchemy"] = 6, ["Cooking"] = 2 } }, -- Murloc Eye
    [731] = { "B", { ["Cooking"] = 1 } }, -- Goretusk Snout
    [765] = { "B", { ["Alchemy"] = 7, ["Herbalism"] = 1 } }, -- Silverleaf
    [769] = { "B", { ["Cooking"] = 2 } }, -- Chunk of Boar Meat
    [774] = { "B", { ["Blacksmithing"] = 5, ["Engineering"] = 4 } }, -- Malachite
    [783] = { "B", { ["Leatherworking"] = 1 } }, -- Light Hide
    [785] = { "B", { ["Alchemy"] = 11, ["Cooking"] = 1 } }, -- Mageroyal
    [814] = { "R", { ["Engineering"] = 2, ["Tailoring"] = 1 } }, -- Flask of Oil
    [818] = { "B", { ["Blacksmithing"] = 16, ["Engineering"] = 3 } }, -- Tigerseye
    [1015] = { "B", { ["Cooking"] = 2 } }, -- Lean Wolf Flank
    [1080] = { "B", { ["Cooking"] = 1 } }, -- Tough Condor Meat
    [1081] = { "B", { ["Cooking"] = 1 } }, -- Crisp Spider Meat
    [1206] = { "B", { ["Blacksmithing"] = 6, ["Engineering"] = 5, ["Leatherworking"] = 1 } }, -- Moss Agate
    [1210] = { "B", { ["Blacksmithing"] = 18, ["Leatherworking"] = 10, ["Tailoring"] = 10, ["Engineering"] = 3, ["Enchanting"] = 2 } }, -- Shadowgem
    [1251] = { "R", { ["First Aid"] = 1 } }, -- Linen Bandage
    [1288] = { "R", { ["Alchemy"] = 1, ["First Aid"] = 1 } }, -- Large Venom Sac
    [1468] = { "B", { ["Cooking"] = 2, ["First Aid"] = 1 } }, -- Murloc Fin
    [1475] = { "R", { ["Cooking"] = 1, ["First Aid"] = 1 } }, -- Small Venom Sac
    [1529] = { "B", { ["Blacksmithing"] = 15, ["Leatherworking"] = 12, ["Engineering"] = 6, ["Tailoring"] = 1 } }, -- Jade
    [1705] = { "B", { ["Blacksmithing"] = 14, ["Engineering"] = 2 } }, -- Lesser Moonstone
    [2251] = { "B", { ["Cooking"] = 1 } }, -- Gooey Spider Leg
    [2318] = { "F", { ["Leatherworking"] = 82, ["Blacksmithing"] = 8, ["Tailoring"] = 6, ["Engineering"] = 3, ["Skinning"] = 1 } }, -- Light Leather
    [2319] = { "F", { ["Leatherworking"] = 54, ["Blacksmithing"] = 16, ["Engineering"] = 16, ["Tailoring"] = 3, ["Skinning"] = 1 } }, -- Medium Leather
    [2320] = { "R", { ["Leatherworking"] = 55, ["Tailoring"] = 37, ["Blacksmithing"] = 1 } }, -- Coarse Thread
    [2321] = { "R", { ["Tailoring"] = 108, ["Leatherworking"] = 86, ["First Aid"] = 1, ["Skinning"] = 1 } }, -- Fine Thread
    [2324] = { "R", { ["Tailoring"] = 12, ["Leatherworking"] = 5 } }, -- Bleach
    [2325] = { "R", { ["Leatherworking"] = 11, ["Tailoring"] = 3 } }, -- Black Dye
    [2447] = { "B", { ["Alchemy"] = 10, ["Cooking"] = 1, ["First Aid"] = 1, ["Herbalism"] = 1 } }, -- Peacebloom
    [2449] = { "B", { ["Alchemy"] = 9 } }, -- Earthroot
    [2450] = { "B", { ["Alchemy"] = 7, ["First Aid"] = 1 } }, -- Briarthorn
    [2452] = { "B", { ["Alchemy"] = 6, ["Cooking"] = 1, ["Enchanting"] = 1 } }, -- Swiftthistle
    [2453] = { "B", { ["Alchemy"] = 7, ["First Aid"] = 1 } }, -- Bruiseweed
    [2589] = { "B", { ["Engineering"] = 8, ["Blacksmithing"] = 3, ["First Aid"] = 2, ["Tailoring"] = 1 } }, -- Linen Cloth
    [2592] = { "B", { ["Engineering"] = 10, ["First Aid"] = 3, ["Tailoring"] = 1 } }, -- Wool Cloth
    [2604] = { "R", { ["Tailoring"] = 31 } }, -- Red Dye
    [2605] = { "R", { ["Tailoring"] = 10, ["Blacksmithing"] = 6, ["Leatherworking"] = 3 } }, -- Green Dye
    [2672] = { "B", { ["Cooking"] = 2 } }, -- Stringy Wolf Meat
    [2673] = { "B", { ["Cooking"] = 1 } }, -- Coyote Meat
    [2674] = { "B", { ["Cooking"] = 1 } }, -- Crawler Meat
    [2675] = { "B", { ["Cooking"] = 2 } }, -- Crawler Claw
    [2677] = { "B", { ["Cooking"] = 2 } }, -- Boar Ribs
    [2678] = { "R", { ["Cooking"] = 26, ["First Aid"] = 3 } }, -- Mild Spices
    [2692] = { "R", { ["Cooking"] = 29, ["First Aid"] = 4 } }, -- Hot Spices
    [2770] = { "B", { ["Mining"] = 1 } }, -- Copper Ore
    [2771] = { "B", { ["Mining"] = 1 } }, -- Tin Ore
    [2772] = { "B", { ["Mining"] = 2, ["Enchanting"] = 1 } }, -- Iron Ore
    [2775] = { "B", { ["Enchanting"] = 1, ["Mining"] = 1 } }, -- Silver Ore
    [2776] = { "B", { ["Mining"] = 1 } }, -- Gold Ore
    [2835] = { "B", { ["Blacksmithing"] = 4, ["Engineering"] = 1, ["Mining"] = 1 } }, -- Rough Stone
    [2836] = { "B", { ["Blacksmithing"] = 3, ["Engineering"] = 1 } }, -- Coarse Stone
    [2838] = { "B", { ["Blacksmithing"] = 3, ["Engineering"] = 1, ["Mining"] = 1 } }, -- Heavy Stone
    [2840] = { "F", { ["Blacksmithing"] = 51, ["Engineering"] = 11, ["Mining"] = 2, ["Leatherworking"] = 1 } }, -- Copper Bar
    [2841] = { "F", { ["Blacksmithing"] = 69, ["Engineering"] = 12 } }, -- Bronze Bar
    [2842] = { "F", { ["Blacksmithing"] = 34, ["Tailoring"] = 18, ["Engineering"] = 2, ["Mining"] = 1 } }, -- Silver Bar
    [2880] = { "R", { ["Blacksmithing"] = 19, ["Engineering"] = 3 } }, -- Weak Flux
    [2886] = { "B", { ["Cooking"] = 1 } }, -- Crag Boar Rib
    [2924] = { "B", { ["Cooking"] = 1 } }, -- Crocolisk Meat
    [2934] = { "B", { ["Leatherworking"] = 1 } }, -- Ruined Leather Scraps
    [2996] = { "F", { ["Tailoring"] = 45, ["Engineering"] = 1 } }, -- Bolt of Linen Cloth
    [2997] = { "F", { ["Tailoring"] = 48, ["Leatherworking"] = 3 } }, -- Bolt of Woolen Cloth
    [3172] = { "B", { ["Cooking"] = 1 } }, -- Boar Intestines
    [3173] = { "B", { ["Cooking"] = 2 } }, -- Bear Meat
    [3174] = { "B", { ["Cooking"] = 2, ["First Aid"] = 1 } }, -- Spider Ichor
    [3182] = { "R", { ["Tailoring"] = 13, ["Leatherworking"] = 9 } }, -- Spider's Silk
    [3355] = { "B", { ["Alchemy"] = 9 } }, -- Wild Steelbloom
    [3356] = { "B", { ["Alchemy"] = 15, ["Enchanting"] = 1, ["Leatherworking"] = 1 } }, -- Kingsblood
    [3357] = { "B", { ["Alchemy"] = 5, ["Cooking"] = 1, ["First Aid"] = 1 } }, -- Liferoot
    [3358] = { "B", { ["Alchemy"] = 10 } }, -- Khadgar's Whisker
    [3369] = { "B", { ["Alchemy"] = 5 } }, -- Grave Moss
    [3371] = { "R", { ["Alchemy"] = 37, ["First Aid"] = 2, ["Enchanting"] = 1, ["Fishing"] = 1 } }, -- Empty Vial
    [3372] = { "R", { ["Alchemy"] = 51, ["Enchanting"] = 3, ["First Aid"] = 2 } }, -- Leaded Vial
    [3404] = { "B", { ["Cooking"] = 3 } }, -- Buzzard Wing
    [3466] = { "R", { ["Blacksmithing"] = 22 } }, -- Strong Flux
    [3470] = { "R", { ["Blacksmithing"] = 31 } }, -- Rough Grinding Stone
    [3478] = { "R", { ["Blacksmithing"] = 54 } }, -- Coarse Grinding Stone
    [3486] = { "R", { ["Blacksmithing"] = 70 } }, -- Heavy Grinding Stone
    [3575] = { "F", { ["Blacksmithing"] = 34, ["Engineering"] = 10, ["Alchemy"] = 2, ["Mining"] = 1, ["Skinning"] = 1 } }, -- Iron Bar
    [3576] = { "F", { ["Mining"] = 1 } }, -- Tin Bar
    [3577] = { "F", { ["Blacksmithing"] = 31, ["Tailoring"] = 12, ["Engineering"] = 2 } }, -- Gold Bar
    [3667] = { "B", { ["Cooking"] = 2 } }, -- Tender Crocolisk Meat
    [3685] = { "B", { ["Cooking"] = 2 } }, -- Raptor Egg
    [3712] = { "B", { ["Cooking"] = 3 } }, -- Turtle Meat
    [3713] = { "R", { ["Cooking"] = 27, ["First Aid"] = 3 } }, -- Soothing Spices
    [3730] = { "B", { ["Cooking"] = 3 } }, -- Big Bear Meat
    [3731] = { "B", { ["Cooking"] = 2 } }, -- Lion Meat
    [3818] = { "B", { ["Alchemy"] = 9, ["Cooking"] = 1 } }, -- Fadeleaf
    [3819] = { "B", { ["Alchemy"] = 8, ["Enchanting"] = 1 } }, -- Wintersbite
    [3820] = { "B", { ["Alchemy"] = 8 } }, -- Stranglekelp
    [3821] = { "B", { ["Alchemy"] = 15, ["Cooking"] = 1 } }, -- Goldthorn
    [3857] = { "B", { ["Mining"] = 2 } }, -- Coal
    [3858] = { "B", { ["Alchemy"] = 1, ["Mining"] = 1 } }, -- Mithril Ore
    [3859] = { "F", { ["Blacksmithing"] = 40, ["Engineering"] = 1 } }, -- Steel Bar
    [3860] = { "F", { ["Blacksmithing"] = 54, ["Engineering"] = 37, ["Alchemy"] = 1 } }, -- Mithril Bar
    [3864] = { "B", { ["Blacksmithing"] = 15, ["Engineering"] = 10, ["Leatherworking"] = 9, ["Tailoring"] = 1 } }, -- Citrine
    [4231] = { "F", { ["Leatherworking"] = 49 } }, -- Cured Light Hide
    [4232] = { "B", { ["Leatherworking"] = 1 } }, -- Medium Hide
    [4233] = { "F", { ["Leatherworking"] = 45 } }, -- Cured Medium Hide
    [4234] = { "F", { ["Leatherworking"] = 70, ["Engineering"] = 27, ["Blacksmithing"] = 25, ["Tailoring"] = 10, ["Skinning"] = 1 } }, -- Heavy Leather
    [4235] = { "B", { ["Leatherworking"] = 1 } }, -- Heavy Hide
    [4236] = { "F", { ["Leatherworking"] = 49 } }, -- Cured Heavy Hide
    [4289] = { "R", { ["Leatherworking"] = 3 } }, -- Salt
    [4291] = { "R", { ["Tailoring"] = 47, ["Leatherworking"] = 41, ["First Aid"] = 1 } }, -- Silken Thread
    [4304] = { "F", { ["Leatherworking"] = 80, ["Blacksmithing"] = 15, ["Engineering"] = 12, ["Tailoring"] = 5, ["First Aid"] = 1 } }, -- Thick Leather
    [4305] = { "F", { ["Tailoring"] = 100, ["Leatherworking"] = 4, ["Engineering"] = 1 } }, -- Bolt of Silk Cloth
    [4306] = { "B", { ["Engineering"] = 7, ["First Aid"] = 2, ["Tailoring"] = 1 } }, -- Silk Cloth
    [4337] = { "R", { ["Tailoring"] = 6, ["Engineering"] = 1, ["Leatherworking"] = 1 } }, -- Thick Spider's Silk
    [4338] = { "B", { ["Blacksmithing"] = 5, ["Engineering"] = 4, ["First Aid"] = 2, ["Leatherworking"] = 1, ["Tailoring"] = 1 } }, -- Mageweave Cloth
    [4339] = { "F", { ["Tailoring"] = 81, ["Engineering"] = 2 } }, -- Bolt of Mageweave
    [4340] = { "R", { ["Leatherworking"] = 8, ["Tailoring"] = 7 } }, -- Gray Dye
    [4341] = { "R", { ["Tailoring"] = 1 } }, -- Yellow Dye
    [4342] = { "R", { ["Tailoring"] = 2, ["Alchemy"] = 1 } }, -- Purple Dye
    [4357] = { "R", { ["Engineering"] = 5 } }, -- Rough Blasting Powder
    [4359] = { "R", { ["Engineering"] = 12 } }, -- Handful of Copper Bolts
    [4361] = { "R", { ["Engineering"] = 4 } }, -- Copper Tube
    [4363] = { "R", { ["Engineering"] = 7 } }, -- Copper Modulator
    [4364] = { "R", { ["Engineering"] = 15 } }, -- Coarse Blasting Powder
    [4371] = { "R", { ["Engineering"] = 13 } }, -- Bronze Tube
    [4375] = { "R", { ["Engineering"] = 16 } }, -- Whirring Bronze Gizmo
    [4377] = { "R", { ["Engineering"] = 23 } }, -- Heavy Blasting Powder
    [4382] = { "R", { ["Engineering"] = 10 } }, -- Bronze Framework
    [4387] = { "R", { ["Engineering"] = 9 } }, -- Iron Strut
    [4389] = { "R", { ["Engineering"] = 18 } }, -- Gyrochronatom
    [4399] = { "R", { ["Engineering"] = 2 } }, -- Wooden Stock
    [4400] = { "R", { ["Engineering"] = 5 } }, -- Heavy Stock
    [4402] = { "R", { ["Cooking"] = 2, ["Alchemy"] = 1, ["Engineering"] = 1 } }, -- Small Flame Sac
    [4404] = { "R", { ["Engineering"] = 8 } }, -- Silver Contact
    [4461] = { "B", { ["Leatherworking"] = 3 } }, -- Raptor Hide
    [4470] = { "R", { ["Enchanting"] = 6, ["Cooking"] = 2, ["First Aid"] = 2, ["Fishing"] = 2, ["Skinning"] = 2, ["Tailoring"] = 2, ["Herbalism"] = 1, ["Leatherworking"] = 1 } }, -- Simple Wood
    [4589] = { "R", { ["Tailoring"] = 1 } }, -- Long Elegant Feather
    [4603] = { "B", { ["Cooking"] = 2 } }, -- Raw Spotted Yellowtail
    [4611] = { "R", { ["Engineering"] = 1 } }, -- Blue Pearl
    [4625] = { "B", { ["Alchemy"] = 10, ["Enchanting"] = 3, ["Tailoring"] = 2 } }, -- Firebloom
    [4655] = { "B", { ["Cooking"] = 1 } }, -- Giant Clam Meat
    [5082] = { "B", { ["Leatherworking"] = 1 } }, -- Thin Kodo Leather
    [5116] = { "R", { ["Leatherworking"] = 1 } }, -- Long Tail Feather
    [5465] = { "B", { ["Cooking"] = 1 } }, -- Small Spider Leg
    [5466] = { "B", { ["Cooking"] = 1 } }, -- Scorpid Stinger
    [5467] = { "B", { ["Cooking"] = 1 } }, -- Kodo Meat
    [5468] = { "B", { ["Cooking"] = 1 } }, -- Soft Frenzy Flesh
    [5469] = { "B", { ["Cooking"] = 1 } }, -- Strider Meat
    [5470] = { "B", { ["Cooking"] = 1 } }, -- Thunder Lizard Tail
    [5471] = { "B", { ["Cooking"] = 4 } }, -- Stag Meat
    [5498] = { "B", { ["Blacksmithing"] = 13, ["Leatherworking"] = 12, ["Tailoring"] = 11 } }, -- Small Lustrous Pearl
    [5500] = { "B", { ["Leatherworking"] = 15, ["Blacksmithing"] = 3, ["Tailoring"] = 3, ["Enchanting"] = 1 } }, -- Iridescent Pearl
    [5503] = { "B", { ["Cooking"] = 2 } }, -- Clam Meat
    [5504] = { "B", { ["Cooking"] = 1 } }, -- Tangy Clam Meat
    [5635] = { "R", { ["Blacksmithing"] = 2, ["Alchemy"] = 1 } }, -- Sharp Claw
    [5637] = { "R", { ["Blacksmithing"] = 3, ["Enchanting"] = 2, ["Leatherworking"] = 2, ["Alchemy"] = 1, ["Cooking"] = 1 } }, -- Large Fang
    [5784] = { "R", { ["Leatherworking"] = 3, ["Skinning"] = 1 } }, -- Slimy Murloc Scale
    [5785] = { "R", { ["Leatherworking"] = 3 } }, -- Thick Murloc Scale
    [6037] = { "F", { ["Blacksmithing"] = 33, ["Engineering"] = 13, ["Enchanting"] = 2, ["Mining"] = 1, ["Tailoring"] = 1 } }, -- Truesilver Bar
    [6217] = { "R", { ["Enchanting"] = 1 } }, -- Copper Rod
    [6260] = { "R", { ["Tailoring"] = 16, ["Leatherworking"] = 12 } }, -- Blue Dye
    [6261] = { "R", { ["Leatherworking"] = 8, ["Tailoring"] = 2 } }, -- Orange Dye
    [6289] = { "B", { ["Cooking"] = 1 } }, -- Raw Longjaw Mud Snapper
    [6291] = { "B", { ["Cooking"] = 1, ["Fishing"] = 1 } }, -- Raw Brilliant Smallfish
    [6303] = { "B", { ["Cooking"] = 1 } }, -- Raw Slitherskin Mackerel
    [6308] = { "B", { ["Cooking"] = 1 } }, -- Raw Bristle Whisker Catfish
    [6317] = { "B", { ["Cooking"] = 1 } }, -- Raw Loch Frenzy
    [6338] = { "R", { ["Enchanting"] = 1 } }, -- Silver Rod
    [6358] = { "R", { ["Alchemy"] = 1 } }, -- Oily Blackmouth
    [6359] = { "R", { ["Alchemy"] = 1 } }, -- Firefin Snapper
    [6361] = { "B", { ["Cooking"] = 1 } }, -- Raw Rainbow Fin Albacore
    [6362] = { "B", { ["Cooking"] = 2 } }, -- Raw Rockscale Cod
    [6370] = { "R", { ["Alchemy"] = 4, ["Enchanting"] = 1 } }, -- Blackmouth Oil
    [6371] = { "R", { ["Tailoring"] = 13, ["Alchemy"] = 3, ["Enchanting"] = 1 } }, -- Fire Oil
    [6470] = { "R", { ["Leatherworking"] = 12 } }, -- Deviate Scale
    [6471] = { "R", { ["Leatherworking"] = 2 } }, -- Perfect Deviate Scale
    [6889] = { "B", { ["Cooking"] = 5 } }, -- Small Egg
    [7067] = { "B", { ["Leatherworking"] = 12, ["Tailoring"] = 11, ["Engineering"] = 4, ["Blacksmithing"] = 3, ["Alchemy"] = 2, ["Enchanting"] = 1 } }, -- Elemental Earth
    [7068] = { "F", { ["Engineering"] = 5, ["Tailoring"] = 5, ["Alchemy"] = 1, ["Blacksmithing"] = 1, ["Enchanting"] = 1 } }, -- Elemental Fire
    [7069] = { "B", { ["Leatherworking"] = 15, ["Blacksmithing"] = 2, ["Engineering"] = 2, ["Alchemy"] = 1, ["Tailoring"] = 1 } }, -- Elemental Air
    [7070] = { "B", { ["Leatherworking"] = 15, ["Tailoring"] = 2, ["Alchemy"] = 1, ["Blacksmithing"] = 1, ["First Aid"] = 1 } }, -- Elemental Water
    [7071] = { "R", { ["Tailoring"] = 7, ["Leatherworking"] = 6, ["Blacksmithing"] = 1 } }, -- Iron Buckle
    [7072] = { "R", { ["Tailoring"] = 1 } }, -- Naga Scale
    [7075] = { "B", { ["Blacksmithing"] = 4, ["Leatherworking"] = 4, ["Engineering"] = 3, ["Enchanting"] = 1 } }, -- Core of Earth
    [7076] = { "F", { ["Blacksmithing"] = 18, ["Tailoring"] = 11, ["Leatherworking"] = 10, ["Enchanting"] = 6, ["Engineering"] = 4, ["Alchemy"] = 3 } }, -- Essence of Earth
    [7077] = { "B", { ["Blacksmithing"] = 15, ["Tailoring"] = 13, ["Engineering"] = 3, ["Alchemy"] = 1, ["Enchanting"] = 1, ["Leatherworking"] = 1 } }, -- Heart of Fire
    [7078] = { "F", { ["Leatherworking"] = 17, ["Tailoring"] = 13, ["Blacksmithing"] = 11, ["Enchanting"] = 8, ["Engineering"] = 3, ["Alchemy"] = 2 } }, -- Essence of Fire
    [7079] = { "B", { ["Tailoring"] = 16, ["Blacksmithing"] = 8, ["Engineering"] = 2, ["Enchanting"] = 1, ["Leatherworking"] = 1 } }, -- Globe of Water
    [7080] = { "F", { ["Leatherworking"] = 25, ["Tailoring"] = 21, ["Blacksmithing"] = 11, ["Enchanting"] = 10, ["Alchemy"] = 3, ["Engineering"] = 2, ["First Aid"] = 1 } }, -- Essence of Water
    [7081] = { "B", { ["Blacksmithing"] = 2, ["Enchanting"] = 1 } }, -- Breath of Wind
    [7082] = { "F", { ["Leatherworking"] = 10, ["Enchanting"] = 9, ["Blacksmithing"] = 6, ["Tailoring"] = 4, ["Engineering"] = 3, ["Alchemy"] = 2 } }, -- Essence of Air
    [7191] = { "R", { ["Engineering"] = 9 } }, -- Fused Wiring
    [7286] = { "R", { ["Leatherworking"] = 3 } }, -- Black Whelp Scale
    [7287] = { "R", { ["Leatherworking"] = 1 } }, -- Red Whelp Scale
    [7392] = { "R", { ["Leatherworking"] = 2, ["Enchanting"] = 1 } }, -- Green Whelp Scale
    [7428] = { "B", { ["Leatherworking"] = 2 } }, -- Shadowcat Hide
    [7909] = { "B", { ["Blacksmithing"] = 12, ["Engineering"] = 5, ["Enchanting"] = 1 } }, -- Aquamarine
    [7910] = { "B", { ["Blacksmithing"] = 26, ["Engineering"] = 11, ["Tailoring"] = 2 } }, -- Star Ruby
    [7911] = { "B", { ["Mining"] = 1 } }, -- Truesilver Ore
    [7912] = { "B", { ["Blacksmithing"] = 3, ["Engineering"] = 1 } }, -- Solid Stone
    [7966] = { "R", { ["Blacksmithing"] = 52 } }, -- Solid Grinding Stone
    [7971] = { "B", { ["Blacksmithing"] = 13, ["Tailoring"] = 9, ["Leatherworking"] = 3, ["Enchanting"] = 1 } }, -- Black Pearl
    [7972] = { "B", { ["Alchemy"] = 1, ["Blacksmithing"] = 1, ["Enchanting"] = 1, ["Engineering"] = 1, ["Tailoring"] = 1 } }, -- Ichor of Undeath
    [7974] = { "B", { ["Cooking"] = 2 } }, -- Zesty Clam Meat
    [8146] = { "R", { ["Blacksmithing"] = 5, ["Cooking"] = 1, ["Leatherworking"] = 1 } }, -- Wicked Claw
    [8150] = { "R", { ["Cooking"] = 1, ["Engineering"] = 1, ["Leatherworking"] = 1 } }, -- Deeprock Salt
    [8151] = { "R", { ["Leatherworking"] = 4, ["Engineering"] = 2, ["Enchanting"] = 1 } }, -- Flask of Mojo
    [8152] = { "R", { ["Leatherworking"] = 2, ["Enchanting"] = 1 } }, -- Flask of Big Mojo
    [8153] = { "B", { ["Leatherworking"] = 7, ["Tailoring"] = 3, ["Alchemy"] = 1, ["Blacksmithing"] = 1, ["Enchanting"] = 1, ["Engineering"] = 1 } }, -- Wildvine
    [8154] = { "R", { ["Leatherworking"] = 7 } }, -- Scorpid Scale
    [8165] = { "R", { ["Leatherworking"] = 2 } }, -- Worn Dragonscale
    [8167] = { "R", { ["Leatherworking"] = 7 } }, -- Turtle Scale
    [8168] = { "R", { ["Leatherworking"] = 2, ["Blacksmithing"] = 1 } }, -- Jet Black Feather
    [8169] = { "B", { ["Leatherworking"] = 1 } }, -- Thick Hide
    [8170] = { "F", { ["Leatherworking"] = 164, ["Blacksmithing"] = 21, ["Engineering"] = 14, ["Tailoring"] = 13, ["Enchanting"] = 1, ["First Aid"] = 1 } }, -- Rugged Leather
    [8171] = { "B", { ["Leatherworking"] = 1 } }, -- Rugged Hide
    [8172] = { "F", { ["Leatherworking"] = 45 } }, -- Cured Thick Hide
    [8343] = { "R", { ["Tailoring"] = 94, ["Leatherworking"] = 60, ["First Aid"] = 1 } }, -- Heavy Silken Thread
    [8365] = { "B", { ["Cooking"] = 1, ["Fishing"] = 1 } }, -- Raw Mithril Head Trout
    [8368] = { "B", { ["Leatherworking"] = 1 } }, -- Thick Wolfhide
    [8544] = { "R", { ["First Aid"] = 1 } }, -- Mageweave Bandage
    [8831] = { "B", { ["Alchemy"] = 9, ["Blacksmithing"] = 8, ["Enchanting"] = 4, ["Herbalism"] = 1, ["Tailoring"] = 1 } }, -- Purple Lotus
    [8836] = { "B", { ["Alchemy"] = 7, ["Herbalism"] = 1 } }, -- Arthas' Tears
    [8838] = { "B", { ["Alchemy"] = 11, ["Cooking"] = 1, ["Enchanting"] = 1, ["First Aid"] = 1 } }, -- Sungrass
    [8839] = { "B", { ["Alchemy"] = 9 } }, -- Blindweed
    [8845] = { "B", { ["Alchemy"] = 7 } }, -- Ghost Mushroom
    [8846] = { "B", { ["Alchemy"] = 14 } }, -- Gromsblood
    [8925] = { "R", { ["Alchemy"] = 85, ["Enchanting"] = 3, ["First Aid"] = 2, ["Fishing"] = 1, ["Herbalism"] = 1 } }, -- Crystal Vial
    [8959] = { "B", { ["Cooking"] = 1 } }, -- Raw Spinefin Halibut
    [9060] = { "R", { ["Engineering"] = 6 } }, -- Inlaid Mithril Cylinder
    [9061] = { "R", { ["Engineering"] = 7, ["Cooking"] = 1 } }, -- Goblin Rocket Fuel
    [9210] = { "R", { ["Tailoring"] = 12 } }, -- Ghost Dye
    [9262] = { "B", { ["Alchemy"] = 2, ["Engineering"] = 1 } }, -- Black Vitriol
    [10284] = { "R", { ["Cooking"] = 2 } }, -- Simple Flour
    [10285] = { "R", { ["Tailoring"] = 6, ["Engineering"] = 2 } }, -- Shadow Silk
    [10286] = { "B", { ["Tailoring"] = 3, ["Alchemy"] = 2, ["Engineering"] = 1 } }, -- Heart of the Wild
    [10290] = { "R", { ["Tailoring"] = 1 } }, -- Pink Dye
    [10505] = { "R", { ["Engineering"] = 27 } }, -- Solid Blasting Powder
    [10558] = { "R", { ["Engineering"] = 20 } }, -- Gold Power Core
    [10559] = { "R", { ["Engineering"] = 15 } }, -- Mithril Tube
    [10560] = { "R", { ["Engineering"] = 27 } }, -- Unstable Trigger
    [10561] = { "R", { ["Engineering"] = 22 } }, -- Mithril Casing
    [10620] = { "B", { ["Alchemy"] = 1, ["Mining"] = 1 } }, -- Thorium Ore
    [10647] = { "R", { ["Engineering"] = 2 } }, -- Engineer's Ink
    [10648] = { "R", { ["Engineering"] = 2 } }, -- Blank Parchment
    [10938] = { "B", { ["Enchanting"] = 15, ["Blacksmithing"] = 11 } }, -- Lesser Magic Essence
    [10939] = { "B", { ["Enchanting"] = 5 } }, -- Greater Magic Essence
    [10940] = { "B", { ["Enchanting"] = 31, ["Blacksmithing"] = 10, ["Leatherworking"] = 2 } }, -- Strange Dust
    [10978] = { "B", { ["Enchanting"] = 9 } }, -- Small Glimmering Shard
    [10998] = { "B", { ["Enchanting"] = 11 } }, -- Lesser Astral Essence
    [11082] = { "B", { ["Tailoring"] = 18, ["Enchanting"] = 10 } }, -- Greater Astral Essence
    [11083] = { "B", { ["Enchanting"] = 20, ["Leatherworking"] = 2, ["Alchemy"] = 1 } }, -- Soul Dust
    [11084] = { "B", { ["Enchanting"] = 11 } }, -- Large Glimmering Shard
    [11128] = { "R", { ["Enchanting"] = 1 } }, -- Golden Rod
    [11134] = { "B", { ["Enchanting"] = 11, ["Tailoring"] = 4 } }, -- Lesser Mystic Essence
    [11135] = { "B", { ["Enchanting"] = 7 } }, -- Greater Mystic Essence
    [11137] = { "B", { ["Enchanting"] = 26, ["Leatherworking"] = 2, ["Tailoring"] = 2 } }, -- Vision Dust
    [11138] = { "B", { ["Enchanting"] = 3 } }, -- Small Glowing Shard
    [11139] = { "B", { ["Blacksmithing"] = 10, ["Enchanting"] = 7 } }, -- Large Glowing Shard
    [11144] = { "R", { ["Enchanting"] = 1 } }, -- Truesilver Rod
    [11174] = { "B", { ["Enchanting"] = 16 } }, -- Lesser Nether Essence
    [11175] = { "B", { ["Enchanting"] = 18, ["Tailoring"] = 12, ["Engineering"] = 1 } }, -- Greater Nether Essence
    [11176] = { "B", { ["Enchanting"] = 32, ["Tailoring"] = 3, ["Leatherworking"] = 2, ["Alchemy"] = 1 } }, -- Dream Dust
    [11177] = { "B", { ["Enchanting"] = 8 } }, -- Small Radiant Shard
    [11178] = { "B", { ["Enchanting"] = 19, ["Tailoring"] = 8 } }, -- Large Radiant Shard
    [11291] = { "R", { ["Enchanting"] = 17, ["Cooking"] = 1 } }, -- Star Wood
    [11370] = { "B", { ["Mining"] = 1 } }, -- Dark Iron Ore
    [11371] = { "F", { ["Blacksmithing"] = 25, ["Engineering"] = 6 } }, -- Dark Iron Bar
    [11382] = { "B", { ["Blacksmithing"] = 6, ["Enchanting"] = 4 } }, -- Blood of the Mountain
    [12037] = { "B", { ["Cooking"] = 4 } }, -- Mystery Meat
    [12184] = { "B", { ["Cooking"] = 6 } }, -- Raptor Flesh
    [12202] = { "B", { ["Cooking"] = 3 } }, -- Tiger Meat
    [12203] = { "B", { ["Cooking"] = 3 } }, -- Red Wolf Meat
    [12204] = { "B", { ["Cooking"] = 2 } }, -- Heavy Kodo Meat
    [12205] = { "B", { ["Cooking"] = 1 } }, -- White Spider Meat
    [12206] = { "B", { ["Cooking"] = 2 } }, -- Tender Crab Meat
    [12207] = { "B", { ["Cooking"] = 4 } }, -- Giant Egg
    [12208] = { "B", { ["Cooking"] = 1 } }, -- Tender Wolf Meat
    [12223] = { "B", { ["Cooking"] = 2 } }, -- Meaty Bat Wing
    [12359] = { "F", { ["Blacksmithing"] = 113, ["Engineering"] = 17, ["Alchemy"] = 1, ["Enchanting"] = 1, ["Mining"] = 1 } }, -- Thorium Bar
    [12360] = { "F", { ["Blacksmithing"] = 81, ["Engineering"] = 6, ["Mining"] = 1, ["Tailoring"] = 1 } }, -- Arcanite Bar
    [12361] = { "B", { ["Blacksmithing"] = 25, ["Engineering"] = 2, ["Enchanting"] = 1, ["Leatherworking"] = 1 } }, -- Blue Sapphire
    [12363] = { "B", { ["Alchemy"] = 1, ["Enchanting"] = 1, ["Engineering"] = 1 } }, -- Arcane Crystal
    [12364] = { "B", { ["Blacksmithing"] = 16, ["Leatherworking"] = 3, ["Engineering"] = 1, ["Tailoring"] = 1 } }, -- Huge Emerald
    [12365] = { "B", { ["Blacksmithing"] = 4, ["Engineering"] = 3, ["Mining"] = 1 } }, -- Dense Stone
    [12607] = { "R", { ["Leatherworking"] = 3 } }, -- Brilliant Chromatic Scale
    [12644] = { "R", { ["Blacksmithing"] = 23 } }, -- Dense Grinding Stone
    [12655] = { "F", { ["Blacksmithing"] = 41, ["Engineering"] = 1, ["Mining"] = 1 } }, -- Enchanted Thorium Bar
    [12662] = { "R", { ["Blacksmithing"] = 5, ["Tailoring"] = 4 } }, -- Demonic Rune
    [12799] = { "B", { ["Blacksmithing"] = 16, ["Engineering"] = 3, ["Leatherworking"] = 1 } }, -- Large Opal
    [12800] = { "B", { ["Blacksmithing"] = 16, ["Engineering"] = 5, ["Tailoring"] = 2, ["Leatherworking"] = 1 } }, -- Azerothian Diamond
    [12803] = { "F", { ["Leatherworking"] = 24, ["Tailoring"] = 12, ["Blacksmithing"] = 9, ["Enchanting"] = 4, ["Engineering"] = 3, ["Alchemy"] = 2 } }, -- Living Essence
    [12804] = { "R", { ["Blacksmithing"] = 5, ["Leatherworking"] = 5, ["Engineering"] = 2, ["Tailoring"] = 2, ["Alchemy"] = 1 } }, -- Powerful Mojo
    [12808] = { "F", { ["Enchanting"] = 6, ["Blacksmithing"] = 4, ["Tailoring"] = 4, ["Engineering"] = 2, ["Alchemy"] = 1 } }, -- Essence of Undeath
    [12809] = { "R", { ["Leatherworking"] = 5, ["Blacksmithing"] = 4, ["Tailoring"] = 3, ["Enchanting"] = 1 } }, -- Guardian Stone
    [12810] = { "F", { ["Leatherworking"] = 55, ["Blacksmithing"] = 27, ["Tailoring"] = 19, ["Enchanting"] = 12, ["Engineering"] = 6 } }, -- Enchanted Leather
    [12811] = { "R", { ["Leatherworking"] = 16, ["Blacksmithing"] = 10, ["Tailoring"] = 10, ["Enchanting"] = 8, ["Engineering"] = 1 } }, -- Righteous Orb
    [13422] = { "R", { ["Alchemy"] = 1 } }, -- Stonescale Eel
    [13423] = { "R", { ["Alchemy"] = 4, ["Leatherworking"] = 1 } }, -- Stonescale Oil
    [13463] = { "B", { ["Alchemy"] = 25 } }, -- Dreamfoil
    [13464] = { "B", { ["Alchemy"] = 7, ["First Aid"] = 1 } }, -- Golden Sansam
    [13465] = { "B", { ["Alchemy"] = 11, ["Cooking"] = 1, ["Herbalism"] = 1 } }, -- Mountain Silversage
    [13466] = { "B", { ["Alchemy"] = 11 } }, -- Plaguebloom
    [13467] = { "B", { ["Alchemy"] = 7, ["Enchanting"] = 1, ["Engineering"] = 1 } }, -- Icecap
    [13468] = { "B", { ["Alchemy"] = 8, ["Enchanting"] = 1, ["Tailoring"] = 1 } }, -- Black Lotus
    [13754] = { "B", { ["Cooking"] = 1 } }, -- Raw Glossy Mightfish
    [13756] = { "B", { ["Cooking"] = 1 } }, -- Raw Summer Bass
    [13758] = { "B", { ["Cooking"] = 2 } }, -- Raw Redgill
    [13759] = { "B", { ["Cooking"] = 1 } }, -- Raw Nightfin Snapper
    [13760] = { "B", { ["Cooking"] = 1 } }, -- Raw Sunscale Salmon
    [13888] = { "B", { ["Cooking"] = 3 } }, -- Darkclaw Lobster
    [13889] = { "B", { ["Cooking"] = 1 } }, -- Raw Whitescale Salmon
    [13926] = { "B", { ["Tailoring"] = 14, ["Blacksmithing"] = 8, ["Enchanting"] = 2 } }, -- Golden Pearl
    [14047] = { "B", { ["Engineering"] = 16, ["Leatherworking"] = 7, ["First Aid"] = 4, ["Enchanting"] = 1, ["Herbalism"] = 1, ["Tailoring"] = 1 } }, -- Runecloth
    [14048] = { "F", { ["Tailoring"] = 177, ["Leatherworking"] = 2, ["Fishing"] = 1 } }, -- Bolt of Runecloth
    [14227] = { "R", { ["Tailoring"] = 53, ["Leatherworking"] = 21, ["Engineering"] = 2 } }, -- Ironweb Spider Silk
    [14256] = { "B", { ["Tailoring"] = 17, ["Leatherworking"] = 1 } }, -- Felcloth
    [14341] = { "R", { ["Leatherworking"] = 194, ["Tailoring"] = 117 } }, -- Rune Thread
    [14342] = { "F", { ["Tailoring"] = 60, ["Leatherworking"] = 2 } }, -- Mooncloth
    [14343] = { "B", { ["Enchanting"] = 9, ["Tailoring"] = 6 } }, -- Small Brilliant Shard
    [14344] = { "B", { ["Enchanting"] = 53, ["Tailoring"] = 6, ["Engineering"] = 1 } }, -- Large Brilliant Shard
    [14530] = { "R", { ["First Aid"] = 2 } }, -- Heavy Runecloth Bandage
    [15407] = { "F", { ["Leatherworking"] = 138, ["Tailoring"] = 5, ["Enchanting"] = 1, ["Engineering"] = 1 } }, -- Cured Rugged Hide
    [15408] = { "R", { ["Leatherworking"] = 46 } }, -- Heavy Scorpid Scale
    [15409] = { "R", { ["Leatherworking"] = 1 } }, -- Refined Deeprock Salt
    [15410] = { "R", { ["Leatherworking"] = 2, ["Alchemy"] = 1 } }, -- Scale of Onyxia
    [15412] = { "R", { ["Leatherworking"] = 8 } }, -- Green Dragonscale
    [15414] = { "R", { ["Leatherworking"] = 4 } }, -- Red Dragonscale
    [15415] = { "R", { ["Leatherworking"] = 8 } }, -- Blue Dragonscale
    [15416] = { "R", { ["Leatherworking"] = 13 } }, -- Black Dragonscale
    [15417] = { "R", { ["Leatherworking"] = 4, ["Blacksmithing"] = 1 } }, -- Devilsaur Leather
    [15419] = { "R", { ["Leatherworking"] = 3 } }, -- Warbear Leather
    [15420] = { "R", { ["Leatherworking"] = 5 } }, -- Ironfeather
    [15422] = { "R", { ["Leatherworking"] = 4 } }, -- Frostsaber Leather
    [15423] = { "R", { ["Leatherworking"] = 5 } }, -- Chimera Leather
    [15992] = { "R", { ["Engineering"] = 18 } }, -- Dense Blasting Powder
    [15994] = { "R", { ["Engineering"] = 23 } }, -- Thorium Widget
    [16000] = { "R", { ["Engineering"] = 12 } }, -- Thorium Tube
    [16006] = { "R", { ["Engineering"] = 16 } }, -- Delicate Arcanite Converter
    [16202] = { "B", { ["Enchanting"] = 9 } }, -- Lesser Eternal Essence
    [16203] = { "B", { ["Enchanting"] = 45, ["Alchemy"] = 4, ["Engineering"] = 1, ["Tailoring"] = 1 } }, -- Greater Eternal Essence
    [16204] = { "B", { ["Enchanting"] = 45, ["Engineering"] = 2 } }, -- Illusion Dust
    [16206] = { "R", { ["Enchanting"] = 1 } }, -- Arcanite Rod
    [16583] = { "R", { ["Engineering"] = 1 } }, -- Demonic Figurine
    [17010] = { "R", { ["Blacksmithing"] = 15, ["Leatherworking"] = 6, ["Tailoring"] = 5, ["Engineering"] = 2, ["Mining"] = 1 } }, -- Fiery Core
    [17011] = { "R", { ["Blacksmithing"] = 15, ["Leatherworking"] = 6, ["Engineering"] = 3, ["Tailoring"] = 3 } }, -- Lava Core
    [17012] = { "R", { ["Leatherworking"] = 5, ["Blacksmithing"] = 2, ["Tailoring"] = 2 } }, -- Core Leather
    [17034] = { "R", { ["Enchanting"] = 2 } }, -- Maple Seed
    [17035] = { "R", { ["Enchanting"] = 1 } }, -- Stranglethorn Seed
    [17056] = { "R", { ["Engineering"] = 1 } }, -- Light Feather
    [17203] = { "B", { ["Blacksmithing"] = 2 } }, -- Sulfuron Ingot
    [18240] = { "R", { ["Leatherworking"] = 2, ["Tailoring"] = 2 } }, -- Ogre Tannin
    [18256] = { "R", { ["Alchemy"] = 6, ["Enchanting"] = 3 } }, -- Imbued Vial
    [18512] = { "R", { ["Leatherworking"] = 11, ["Enchanting"] = 1 } }, -- Larval Acid
    [18562] = { "B", { ["Mining"] = 1 } }, -- Elementium Ore
    [18567] = { "R", { ["Blacksmithing"] = 26, ["Mining"] = 1 } }, -- Elemental Flux
    [18631] = { "R", { ["Engineering"] = 12 } }, -- Truesilver Transformer
    [19441] = { "R", { ["First Aid"] = 1 } }, -- Huge Venom Sac
    [19726] = { "B", { ["Leatherworking"] = 12, ["Blacksmithing"] = 10, ["Tailoring"] = 9, ["Engineering"] = 2 } }, -- Bloodvine
    [19767] = { "R", { ["Leatherworking"] = 3 } }, -- Primal Bat Leather
    [19768] = { "R", { ["Leatherworking"] = 2 } }, -- Primal Tiger Leather
    [19774] = { "B", { ["Blacksmithing"] = 6, ["Engineering"] = 2 } }, -- Souldarite
    [19943] = { "R", { ["Alchemy"] = 1 } }, -- Massive Mojo
    [20381] = { "R", { ["Leatherworking"] = 3, ["Tailoring"] = 2, ["Blacksmithing"] = 1 } }, -- Dreamscale
    [20424] = { "B", { ["Cooking"] = 1 } }, -- Sandworm Meat
    [20498] = { "R", { ["Leatherworking"] = 12 } }, -- Silithid Chitin
    [20500] = { "R", { ["Leatherworking"] = 6 } }, -- Light Silithid Carapace
    [20501] = { "R", { ["Leatherworking"] = 6 } }, -- Heavy Silithid Carapace
    [20520] = { "R", { ["Blacksmithing"] = 4, ["Tailoring"] = 4 } }, -- Dark Rune
    [20725] = { "B", { ["Enchanting"] = 49, ["Blacksmithing"] = 3, ["Engineering"] = 2 } }, -- Nexus Crystal
    [21024] = { "B", { ["Cooking"] = 1 } }, -- Chimaerok Tenderloin
    [21071] = { "B", { ["Cooking"] = 1 } }, -- Raw Sagefish
    [21153] = { "B", { ["Cooking"] = 1 } }, -- Raw Greater Sagefish
    [22202] = { "R", { ["Blacksmithing"] = 13, ["Engineering"] = 1 } }, -- Small Obsidian Shard
    [22203] = { "R", { ["Blacksmithing"] = 8, ["Mining"] = 1 } }, -- Large Obsidian Shard
    [22682] = { "R", { ["Leatherworking"] = 6, ["Tailoring"] = 4, ["Blacksmithing"] = 3 } }, -- Frozen Rune
    [213369] = { "F", { ["Leatherworking"] = 4, ["Engineering"] = 2, ["Blacksmithing"] = 1, ["Tailoring"] = 1 } }, -- Faintly Glowing Leather
    [213370] = { "B", { ["Leatherworking"] = 1 } }, -- Irradiated Leather Scraps
    [213371] = { "R", { ["Alchemy"] = 2 } }, -- Crate of Tainted Gniodine Solution
    [213373] = { "B", { ["Blacksmithing"] = 1 } }, -- Reflective Scrapmetal
    [213376] = { "F", { ["Blacksmithing"] = 2, ["Leatherworking"] = 2, ["Engineering"] = 1 } }, -- Low-Background Truesilver Plates
    [213378] = { "B", { ["Tailoring"] = 1 } }, -- Unstable Microfilament
    [213379] = { "F", { ["Blacksmithing"] = 2, ["Leatherworking"] = 2, ["Engineering"] = 1, ["Tailoring"] = 1 } }, -- Hyperconductive Arcano-Filament
    [213381] = { "R", { ["Engineering"] = 1 } }, -- Pile of Tarnished Gears
    [213383] = { "R", { ["Engineering"] = 2, ["Blacksmithing"] = 1 } }, -- Polished Truesilver Gears
    [215430] = { "R", { ["Engineering"] = 2, ["Alchemy"] = 1 } }, -- Gnomeregan Fallout
    [234012] = { "B", { ["Enchanting"] = 11, ["Alchemy"] = 5, ["Engineering"] = 1 } }, -- Hive Thistle
    [239016] = { "R", { ["Cooking"] = 3 } }, -- Holy Salts
    [239017] = { "R", { ["Cooking"] = 2 } }, -- Exquisite Spices
    [247786] = { "R", { ["Enchanting"] = 3 } }, -- Mote of Magic
    [248815] = { "B", { ["Mining"] = 1 } }, -- Heavy Thorium Ore
    [248819] = { "B", { ["Enchanting"] = 2, ["Alchemy"] = 1 } }, -- Fel Crystal
    [248820] = { "R", { ["Enchanting"] = 2, ["Blacksmithing"] = 1 } }, -- Torbernite
    [248821] = { "B", { ["Alchemy"] = 2 } }, -- Demonsage
    [248822] = { "B", { ["Alchemy"] = 4, ["Enchanting"] = 2, ["Engineering"] = 2, ["Blacksmithing"] = 1 } }, -- Death Lotus
    [248823] = { "B", { ["Alchemy"] = 2 } }, -- Marefoil
    [248824] = { "B", { ["Leatherworking"] = 8 } }, -- Fel Hide
    [248825] = { "B", { ["Leatherworking"] = 52 } }, -- Fel Leather
    [249274] = { "B", { ["Alchemy"] = 1, ["Enchanting"] = 1 } }, -- Stranglevine
    [249391] = { "B", { ["Tailoring"] = 9, ["Enchanting"] = 4, ["Alchemy"] = 1, ["Engineering"] = 1 } }, -- Pyrite
    [249399] = { "B", { ["Alchemy"] = 1, ["Enchanting"] = 1 } }, -- Frilled Lichen
    [249409] = { "R", { ["Tailoring"] = 107, ["Enchanting"] = 12, ["Leatherworking"] = 9, ["Engineering"] = 2 } }, -- Cerulean Dye
    [249410] = { "R", { ["Blacksmithing"] = 30, ["Leatherworking"] = 9, ["Enchanting"] = 4, ["Engineering"] = 2 } }, -- Sulfuric Acid
    [249424] = { "B", { ["Alchemy"] = 1, ["Enchanting"] = 1 } }, -- Rosecap
    [249425] = { "B", { ["Enchanting"] = 1, ["Engineering"] = 1 } }, -- Bauxite
    [249426] = { "B", { ["Engineering"] = 1, ["Mining"] = 1 } }, -- Pitchblende
    [249427] = { "B", { ["Leatherworking"] = 80, ["Blacksmithing"] = 30, ["Tailoring"] = 16 } }, -- Pristine Leather
    [249428] = { "B", { ["Leatherworking"] = 43, ["Tailoring"] = 2, ["Engineering"] = 1 } }, -- Pristine Hide
    [249429] = { "R", { ["Leatherworking"] = 12, ["Engineering"] = 2, ["Tailoring"] = 2 } }, -- Pristine Scale
    [249430] = { "R", { ["Tailoring"] = 51, ["Enchanting"] = 12, ["Engineering"] = 1 } }, -- Magenta Dye
    [249431] = { "R", { ["Tailoring"] = 9, ["Enchanting"] = 3, ["Engineering"] = 3 } }, -- Viridian Dye
    [249432] = { "R", { ["Blacksmithing"] = 25, ["Enchanting"] = 1, ["Engineering"] = 1 } }, -- Sandpaper
    [249726] = { "F", { ["Blacksmithing"] = 10, ["Engineering"] = 3, ["Enchanting"] = 1 } }, -- Azerothium Bar
    [251290] = { "F", { ["Blacksmithing"] = 17, ["Engineering"] = 4 } }, -- Legionite Bar
    [251291] = { "F", { ["Blacksmithing"] = 37, ["Engineering"] = 4, ["Alchemy"] = 1 } }, -- Heavy Thorium Bar
    [251524] = { "R", { ["Cooking"] = 1 } }, -- Whimsyfin
    [255007] = { "R", { ["Engineering"] = 1 } }, -- Golem Isospring
    [255645] = { "R", { ["First Aid"] = 1 } }, -- Swollen Venom Sac
    [260784] = { "R", { ["Engineering"] = 1 } }, -- SAF-T Tabs
    [260794] = { "R", { ["Engineering"] = 2 } }, -- EZ-Thro Wrap
    [260796] = { "R", { ["Engineering"] = 2 } }, -- No Slip SAF-T Padding
    [260799] = { "R", { ["Engineering"] = 1 } }, -- SAF-T Bell
    [260801] = { "R", { ["Engineering"] = 3 } }, -- EZ-Thro Fireproof Fuse
    [260804] = { "R", { ["Engineering"] = 3 } }, -- SAF-T Casing
    [260808] = { "R", { ["Engineering"] = 1 } }, -- EZ-Thro Tru-Trigger
    [260813] = { "R", { ["Engineering"] = 5 } }, -- SAF-T Tube
    [260815] = { "R", { ["Engineering"] = 6 } }, -- EZ-Thro Shell
    [266138] = { "R", { ["Alchemy"] = 1 } }, -- Peculiar Fungus
    [266139] = { "R", { ["Blacksmithing"] = 1 } }, -- Incendius' Fury
    [266140] = { "R", { ["Enchanting"] = 1 } }, -- Scholomance Ritual Candle
    [266141] = { "R", { ["Engineering"] = 1 } }, -- Radiant Power Crystal
    [266142] = { "R", { ["Leatherworking"] = 1 } }, -- Smoldering Hide of the Beast
    [266143] = { "R", { ["Tailoring"] = 1 } }, -- Hexxed Cloth
    [272941] = { "B", { ["Cooking"] = 1 } }, -- Thick Logs
    [273125] = { "R", { ["Alchemy"] = 1 } }, -- Lich's Index Finger
    [273127] = { "R", { ["Blacksmithing"] = 1 } }, -- Golem Heart
    [273128] = { "R", { ["Enchanting"] = 1 } }, -- Maker's Spark
    [273129] = { "R", { ["Engineering"] = 1 } }, -- Essence of Anarchy
    [273130] = { "R", { ["Leatherworking"] = 1 } }, -- Undeath Engine
    [273131] = { "R", { ["Tailoring"] = 1 } }, -- Bottled Screams
    [273295] = { "B", { ["Fishing"] = 1 } }, -- Seasonal Fish Steaks
    [274030] = { "R", { ["Leatherworking"] = 42, ["Blacksmithing"] = 27, ["Tailoring"] = 21, ["Enchanting"] = 6, ["Engineering"] = 1 } }, -- Malleable Essence of Nature
}
