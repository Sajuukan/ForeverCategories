-- ============================================================================
-- ForeverCategories
-- ItemLists.lua
--
-- Curated item lists (exceptions), keyed by material type, followed by the
-- subtype lists (finer groups such as Bolts, Hides or Dust; see the
-- "Subtypes" part at the end of this file).
--
-- These lists are checked BEFORE item-type metadata and name rules. Any item
-- listed here always resolves to the listed type.
--
-- Most materials are sorted by metadata (item type IDs), so lists only hold
-- items metadata cannot identify or gets wrong.
--
-- When changing a listed item's type, bump FC.CACHE_VERSION in
-- ForeverCategories.lua. Adding items that were unknown does not need a bump.
--
-- Any change to this file also bumps MINOR here and in ForeverCategories.lua
-- (both files must carry the same number) and ## Version in
-- ForeverCategories.toc (1.0.<MINOR>).
-- ============================================================================

local addonName, ns = ...

local MAJOR, MINOR = "ForeverCategories-1.0", 6

local FC, loadedMinor = LibStub:GetLibrary(MAJOR, true)

-- A newer copy is already loaded.
if not FC or loadedMinor ~= MINOR then
    return
end

FC.ItemLists = {}

-- ============================================================================
-- Enchanting Materials
-- ============================================================================
--
-- Handled by metadata (Trade Goods / Enchanting, 7|12).
-- Add only items that metadata gets wrong.
--
-- ============================================================================

FC.ItemLists.ENCHANT = {
}

-- ============================================================================
-- Cloth
-- ============================================================================
--
-- Cloth is handled by metadata (Trade Goods / Cloth, 7|5).
-- Listed here: Tailoring-only materials metadata cannot identify
-- (Cloth goes to your Tailoring character).
--
-- ============================================================================

FC.ItemLists.CLOTH = {

    [9210]   = true, -- Ghost Dye
    [4589]   = true, -- Long Elegant Feather
    [7072]   = true, -- Naga Scale
}

-- ============================================================================
-- Engineering Parts
-- ============================================================================
--
-- Engineering parts are handled by metadata (Trade Goods / Parts, 7|1).
-- Listed here: engineering materials that metadata cannot identify
-- (Trade Goods / Other, 7|11). Gems have their own list below.
--
-- ============================================================================

FC.ItemLists.PARTS = {

    -- Flux

    [2880]  = true, -- Weak Flux
    [3466]  = true, -- Strong Flux

    -- Engineering only (from Wowhead "Reagent for")

    [4611]  = true, -- Blue Pearl
    [10648] = true, -- Blank Parchment
}

-- ============================================================================
-- Gems
-- ============================================================================
--
-- Gems and pearls are Trade Goods / Other (7|11), so they must be listed.
-- Used by Blacksmithing, Engineering, Enchanting and others; mailed to the
-- Misc target.
--
-- ============================================================================

FC.ItemLists.GEMS = {

    -- Gems

    [774]   = true, -- Malachite
    [818]   = true, -- Tigerseye
    [1206]  = true, -- Moss Agate
    [1210]  = true, -- Shadowgem
    [1529]  = true, -- Jade
    [1705]  = true, -- Lesser Moonstone
    [3864]  = true, -- Citrine
    [7909]  = true, -- Aquamarine
    [7910]  = true, -- Star Ruby
    [11754] = true, -- Black Diamond
    [12361] = true, -- Blue Sapphire
    [12363] = true, -- Arcane Crystal
    [12364] = true, -- Huge Emerald
    [12799] = true, -- Large Opal
    [12800] = true, -- Azerothian Diamond

    -- Pearls

    [5498]  = true, -- Small Lustrous Pearl
    [5500]  = true, -- Iridescent Pearl
    [7971]  = true, -- Black Pearl
    [13926] = true, -- Golden Pearl

    -- Gem-like, used by several professions (from Wowhead "Reagent for")

    [11382] = true, -- Blood of the Mountain
    [19774] = true, -- Souldarite
    [248819] = true, -- Fel Crystal
}

-- ============================================================================
-- Herbs
-- ============================================================================
--
-- Herbs are handled by metadata (Trade Goods / Herb, 7|9).
-- Listed here: alchemy reagents that travel with herbs to the alchemist.
--
-- ============================================================================

FC.ItemLists.HERB = {

    -- Vials

    [3371]  = true, -- Empty Vial
    [3372]  = true, -- Leaded Vial
    [8925]  = true, -- Crystal Vial
    [18256] = true, -- Imbued Vial

    -- Alchemy only (from Wowhead "Reagent for")

    [9262]  = true, -- Black Vitriol
    [6358]  = true, -- Oily Blackmouth
    [6359]  = true, -- Firefin Snapper
    [13422] = true, -- Stonescale Eel
    [19943] = true, -- Massive Mojo
    [213371] = true, -- Crate of Tainted Gniodine Solution
}

-- ============================================================================
-- Elemental Materials
-- ============================================================================
--
-- Handled by metadata (Trade Goods / Elemental, 7|10).
-- Add only items that metadata gets wrong.
--
-- ============================================================================

FC.ItemLists.ELEMENTAL = {
}

-- ============================================================================
-- Cooking Materials
-- ============================================================================
--
-- Handled by metadata (Trade Goods / Cooking, 7|8).
-- Listed here: cooking ingredients typed as Consumables.
--
-- ============================================================================

FC.ItemLists.COOKING = {

    [159]   = true, -- Refreshing Spring Water
    [13755] = true, -- Winter Squid

    -- Trade Goods / Other used by Cooking (from Wowhead "Reagent for")

    [2678]  = true, -- Mild Spices
    [2692]  = true, -- Hot Spices
    [3713]  = true, -- Soothing Spices
    [7973]  = true, -- Big-mouth Clam
    [5523]  = true, -- Small Barnacled Clam
    [5524]  = true, -- Thick-shelled Clam
    [251524] = true, -- Whimsyfin
    [272941] = true, -- Thick Logs
    [4471]  = true, -- Flint and Tinder (campfire)
}

-- ============================================================================
-- Leather Materials
-- ============================================================================
--
-- Handled by metadata (Trade Goods / Leather, 7|6).
-- Add only leatherworking materials metadata cannot identify.
--
-- ============================================================================

FC.ItemLists.LEATHER = {

    -- Leatherworking only (from Wowhead "Reagent for")

    [8152]  = true, -- Flask of Big Mojo
}

-- ============================================================================
-- Metal & Stone (Ore / Bars / Stone)
-- ============================================================================
--
-- All of these share one item type (Trade Goods / Metal & Stone, 7|7), so
-- the game cannot tell ore from bars from stone. Listing them by ID makes
-- these categories work in every language. Built from an in-game scan of
-- every Metal & Stone item ID.
--
-- English name rules (" Ore", " Bar", " Stone") remain as a fallback for
-- new Metal & Stone items not listed here.
--
-- ============================================================================

FC.ItemLists.ORE = {

    [2770]   = true, -- Copper Ore
    [2771]   = true, -- Tin Ore
    [2772]   = true, -- Iron Ore
    [2775]   = true, -- Silver Ore
    [2776]   = true, -- Gold Ore
    [3858]   = true, -- Mithril Ore
    [7911]   = true, -- Truesilver Ore
    [10620]  = true, -- Thorium Ore
    [11099]  = true, -- Dark Iron Ore (alternate)
    [11370]  = true, -- Dark Iron Ore
    [18562]  = true, -- Elementium Ore

    [3857]   = true, -- Coal (smelting reagent)

    -- Quest-item ores (not Metal & Stone, so name rules skip them)

    [3340]   = true, -- Incendicite Ore
    [5833]   = true, -- Indurium Ore

    -- WoW Forever

    [248815] = true, -- Heavy Thorium Ore
    [249391] = true, -- Pyrite
    [249425] = true, -- Bauxite
    [249426] = true, -- Pitchblende
}

FC.ItemLists.BARS = {

    [2840]   = true, -- Copper Bar
    [2841]   = true, -- Bronze Bar
    [2842]   = true, -- Silver Bar
    [3575]   = true, -- Iron Bar
    [3576]   = true, -- Tin Bar
    [3577]   = true, -- Gold Bar
    [3859]   = true, -- Steel Bar
    [3860]   = true, -- Mithril Bar
    [3861]   = true, -- Blacksteel Bar
    [6037]   = true, -- Truesilver Bar
    [11371]  = true, -- Dark Iron Bar
    [12359]  = true, -- Thorium Bar
    [12360]  = true, -- Arcanite Bar
    [12655]  = true, -- Enchanted Thorium Bar
    [17203]  = true, -- Sulfuron Ingot
    [17771]  = true, -- Elementium Bar

    [18567]  = true, -- Elemental Flux (blacksmithing reagent)

    -- WoW Forever

    [249726] = true, -- Azerothium Bar
    [251290] = true, -- Legionite Bar
    [251291] = true, -- Heavy Thorium Bar

    -- Season of Discovery (Blacksmithing only)

    [213373] = true, -- Reflective Scrapmetal
    [213376] = true, -- Low-Background Truesilver Plates

    -- Blacksmithing only

    [17204] = true, -- Eye of Sulfuras (Sulfuron Hammer)
    [286644] = true, -- Shattered Atal'ai Spear
}

FC.ItemLists.STONE = {

    [2835]   = true, -- Rough Stone
    [2836]   = true, -- Coarse Stone
    [2838]   = true, -- Heavy Stone
    [7912]   = true, -- Solid Stone
    [12365]  = true, -- Dense Stone

    -- Grinding stones (used by Blacksmithing and Engineering)

    [3470]   = true, -- Rough Grinding Stone
    [3478]   = true, -- Coarse Grinding Stone
    [3486]   = true, -- Heavy Grinding Stone
    [7966]   = true, -- Solid Grinding Stone
    [12644]  = true, -- Dense Grinding Stone

    [22202]  = true, -- Small Obsidian Shard
    [22203]  = true, -- Large Obsidian Shard
}

-- ============================================================================
-- Misc Trade Goods
-- ============================================================================
--
-- Materials used by more than one profession, or by professions without
-- their own category (e.g. First Aid).
--
-- ============================================================================

FC.ItemLists.MISC = {

    -- Venom sacs

    [1475]  = true, -- Small Venom Sac (First Aid, Cooking)
    [1288]  = true, -- Large Venom Sac (First Aid, Alchemy)

    -- Used by several professions (checked on Wowhead "Reagent for")

    [5635]  = true, -- Sharp Claw (Blacksmithing, Alchemy)
    [12809] = true, -- Guardian Stone (Blacksmithing, Leatherworking, Tailoring, Enchanting)

    -- Used by several professions (from Wowhead "Reagent for")

    [248820] = true, -- Torbernite
    [6370]  = true, -- Blackmouth Oil
    [6371]  = true, -- Fire Oil
    [13423] = true, -- Stonescale Oil
    [8151]  = true, -- Flask of Mojo
    [12804] = true, -- Powerful Mojo
    [18512] = true, -- Larval Acid
    [249410] = true, -- Sulfuric Acid
    [4402]  = true, -- Small Flame Sac
    [20520] = true, -- Dark Rune
    [12662] = true, -- Demonic Rune
    [12811] = true, -- Righteous Orb
    [17010] = true, -- Fiery Core
    [17011] = true, -- Lava Core
    [22682] = true, -- Frozen Rune
    [18240] = true, -- Ogre Tannin
    [5637]  = true, -- Large Fang
    [8146]  = true, -- Wicked Claw
    [4470]  = true, -- Simple Wood
    [11291] = true, -- Star Wood

    -- Bleach and dyes (Tailoring, Leatherworking and others)

    [2324]  = true, -- Bleach
    [2325]  = true, -- Black Dye
    [2604]  = true, -- Red Dye
    [2605]  = true, -- Green Dye
    [4340]  = true, -- Gray Dye
    [4341]  = true, -- Yellow Dye
    [4342]  = true, -- Purple Dye
    [6260]  = true, -- Blue Dye
    [6261]  = true, -- Orange Dye
    [10290] = true, -- Pink Dye
    [249409] = true, -- Cerulean Dye
    [249430] = true, -- Magenta Dye
    [249431] = true, -- Viridian Dye

    -- Venom sacs used only by First Aid (no First Aid category)

    [19441] = true, -- Huge Venom Sac
    [255645] = true, -- Swollen Venom Sac
}

-- ============================================================================
-- Fishing Supplies
-- ============================================================================
--
-- Items used BY the fisher (lures, baubles).
-- Raw fish belong to COOKING.
-- Fishing poles are intentionally excluded.
--
-- ============================================================================

FC.ItemLists.FISHING = {

    [6529]  = true, -- Shiny Bauble
    [6530]  = true, -- Nightcrawlers
    [6532]  = true, -- Bright Baubles
    [6533]  = true, -- Aquadynamic Fish Attractor
    [6811]  = true, -- Aquadynamic Fish Lens
    [7307]  = true, -- Flesh Eating Worm

    -- Fishing tools

    [273636] = true, -- Chef's Knife
}

-- ============================================================================
-- Reputation Items
-- ============================================================================
--
-- Items primarily collected for reputation turn-ins.
--
-- ============================================================================

FC.ItemLists.REPUTATION = {

    --------------------------------------------------------------------------
    -- Zul'Gurub Coins
    --------------------------------------------------------------------------

    [19698] = true, -- Zulian Coin
    [19699] = true, -- Razzashi Coin
    [19700] = true, -- Hakkari Coin
    [19701] = true, -- Gurubashi Coin
    [19702] = true, -- Vilebranch Coin
    [19703] = true, -- Witherbark Coin
    [19704] = true, -- Sandfury Coin
    [19705] = true, -- Skullsplitter Coin
    [19706] = true, -- Bloodscalp Coin

    --------------------------------------------------------------------------
    -- Zul'Gurub Bijous
    --------------------------------------------------------------------------

    [19707] = true, -- Red Hakkari Bijou
    [19708] = true, -- Blue Hakkari Bijou
    [19709] = true, -- Yellow Hakkari Bijou
    [19710] = true, -- Orange Hakkari Bijou
    [19711] = true, -- Green Hakkari Bijou
    [19712] = true, -- Purple Hakkari Bijou
    [19713] = true, -- Bronze Hakkari Bijou
    [19714] = true, -- Silver Hakkari Bijou
    [19715] = true, -- Gold Hakkari Bijou

    --------------------------------------------------------------------------
    -- Argent Dawn
    --------------------------------------------------------------------------

    [12840] = true, -- Minion's Scourgestone
    [12841] = true, -- Invader's Scourgestone
    [12843] = true, -- Corruptor's Scourgestone

    --------------------------------------------------------------------------
    -- Cenarion Circle
    --------------------------------------------------------------------------

    [20404] = true, -- Encrypted Twilight Text

    --------------------------------------------------------------------------
    -- WoW Forever
    --------------------------------------------------------------------------

    [255663] = true, -- Windstone

    -- Turn-in items

    [13757] = true, -- Lightning Eel (Light's Hope Chapel)
    [232454] = true, -- Emblem of the Wild Gods
    [232455] = true, -- Emblem of Dishonor
    [232456] = true, -- Emblem of the Violet Eye
    [232457] = true, -- Emblem of the Worldcore
    [235786] = true, -- Karazhan Curio
    [227801] = true, -- Firelands Ember
}

-- ============================================================================
-- Waylaid Supplies
-- ============================================================================

FC.ItemLists.WAYLAID = {

	[248682] = true, -- Waylaid Crate: Apprentice Herbs
	[248683] = true, -- Waylaid Crate: Apprentice Ore
	[248685] = true, -- Waylaid Crate: Apprentice Curiosities

    -- Base Shipments

    [211365] = true,
    [211367] = true,
    [211368] = true,
    [211840] = true,
    [211841] = true,

    [217337] = true,
    [217338] = true,
    [217339] = true,

    [221008] = true,
    [221009] = true,
    [221010] = true,

    [237504] = true,

    -- Classic Waylaid

    [210771] = true,
    [210772] = true,

    [211315] = true,
    [211316] = true,
    [211317] = true,
    [211318] = true,
    [211319] = true,
    [211320] = true,
    [211321] = true,
    [211322] = true,
    [211323] = true,
    [211324] = true,
    [211325] = true,
    [211326] = true,
    [211327] = true,
    [211328] = true,
    [211329] = true,
    [211330] = true,
    [211331] = true,
    [211332] = true,

    [211819] = true,
    [211820] = true,
    [211821] = true,
    [211822] = true,
    [211823] = true,
    [211824] = true,
    [211825] = true,
    [211826] = true,
    [211827] = true,
    [211828] = true,
    [211829] = true,
    [211830] = true,
    [211831] = true,
    [211832] = true,
    [211833] = true,
    [211834] = true,
    [211835] = true,
    [211836] = true,
    [211837] = true,
    [211838] = true,
    [211839] = true,

    [211934] = true,
    [211935] = true,

    -- Advanced Waylaid

    [215385] = true,
    [215386] = true,
    [215387] = true,
    [215388] = true,
    [215389] = true,
    [215390] = true,
    [215391] = true,
    [215392] = true,
    [215393] = true,
    [215394] = true,
    [215395] = true,
    [215396] = true,
    [215397] = true,
    [215398] = true,
    [215399] = true,
    [215400] = true,
    [215401] = true,
    [215402] = true,
    [215403] = true,
    [215404] = true,
    [215405] = true,
    [215406] = true,
    [215407] = true,
    [215408] = true,
    [215409] = true,
    [215410] = true,
    [215411] = true,
    [215412] = true,
    [215413] = true,
    [215414] = true,
    [215415] = true,
    [215416] = true,
    [215417] = true,
    [215418] = true,
    [215419] = true,
    [215420] = true,
    [215421] = true,

    -- End Game Waylaid

    [220918] = true,
    [220919] = true,
    [220920] = true,
    [220921] = true,
    [220922] = true,
    [220923] = true,
    [220924] = true,
    [220925] = true,
    [220926] = true,
    [220927] = true,
    [220928] = true,
    [220929] = true,
    [220930] = true,
    [220931] = true,
    [220932] = true,
    [220933] = true,
    [220934] = true,
    [220935] = true,
    [220936] = true,
    [220937] = true,
    [220938] = true,
    [220939] = true,
    [220940] = true,
    [220941] = true,
    [220942] = true,

    -- Waylaid crates

    [211933] = true, -- Waylaid Supplies: Rough Stone
}

-- ============================================================================
-- Ignored (never mailed, not "unknown")
-- ============================================================================
--
-- Trade Goods no profession uses, finished products, and library books. They resolve to
-- Never Mail, so they are never attached and stay off /mf unknown.
--
-- ============================================================================

FC.ItemLists.IGNORE = {

    -- Rogue items

    [2929]   = true, -- Tomb Rot (poisons)
    [2932]   = true, -- Torment Vine (poisons)
    [7872]   = true, -- Rusty Thieves' Tools (lockpicking)

    -- First Aid finished products

    [255715] = true, -- Potent Anti-Venom
    [255716] = true, -- Simple Poultice
    [255717] = true, -- Clever Poultice
    [255718] = true, -- Superior Poultice
    [255719] = true, -- Powerful Poultice
    [255720] = true, -- Woolen Tourniquet
    [255721] = true, -- Leather Tourniquet
    [255722] = true, -- Surgical Tourniquet

    -- No known use

    [878]    = true, -- Fist-sized Spinneret
    [20423]  = true, -- Sandy Scorpid Claw
    [23055]  = true, -- Word of Thawing
    [211845] = true, -- Blackfathom Sharpening Stone
    [241652] = true, -- Discolored Beast Heart

    -- Library books (turned in at a library; the game calls them Reagents)

    [203754] = true, -- Archmage Antonidas: The Unabridged Autobiography
    [203755] = true, -- Archmage Theocritus' Research Journal
    [207972] = true, -- The Lessons of Ta'zo
    [208185] = true, -- The Apothecary's Metaphysical Primer
    [208800] = true, -- Baxtan: On Destructive Magics
    [208860] = true, -- Rumi of Gnomeregan: The Collected Works
    [209843] = true, -- Nar'thalas Almanac, Vol. 74
    [209844] = true, -- The Dalaran Digest, Vol. 23
    [209845] = true, -- Bewitchments and Glamours
    [209846] = true, -- Secrets of the Dreamers
    [209847] = true, -- Arcanic Systems Manual
    [209848] = true, -- Goaz Scrolls
    [209849] = true, -- Crimes Against Anatomy
    [209850] = true, -- Runes of the Sorcerer-Kings
    [209851] = true, -- Fury of the Land
    [210177] = true, -- Ataeric: On Arcane Curiosities
    [213165] = true, -- Basilisks: Should Petrification be Feared?
    [215683] = true, -- Geomancy: The Stone-Cold Truth
    [215815] = true, -- Defensive Magics 101
    [215816] = true, -- A Web of Lies: Debunking Myths and Legends
    [215817] = true, -- Demons and You
    [215820] = true, -- Mummies: A Guide to the Unsavory Undead
    [215822] = true, -- RwlRwlRwlRwl!
    [215824] = true, -- A Luddite's Guide to Caring for Your Demonic Pet
    [220345] = true, -- Sanguine Sorcery
    [220346] = true, -- Legends of the Tidesages
    [220347] = true, -- The Liminal and the Arcane
    [220348] = true, -- Everyday Etiquette
    [220349] = true, -- Stonewrought Design
    [220350] = true, -- Venomous Journeys
    [220352] = true, -- A Mind of Metal
    [220353] = true, -- Conjurer's Codex
    [228132] = true, -- Undead Potatoes
    [228133] = true, -- Magma or Lava?
    [228134] = true, -- Northern Kalimdor - A Comprehensive Guide
    [228135] = true, -- A Study of the Light
    [228136] = true, -- Ka-Boom!
    [228138] = true, -- The Knight and the Lady
    [228140] = true, -- Scourge: Undead Menace or Misunderstood?
    [228141] = true, -- Necromancy 101
}

-- ############################################################################
-- Subtypes
-- ############################################################################
--
-- Finer groups used by Bank-it Forever's buttons (Mailbox Forever does not
-- use them). They never change an item's type: Bolt of Linen Cloth is type
-- CLOTH and subtype BOLT.
--
-- Each item belongs to at most one subtype list. Items used by several
-- professions in different ways (Guardian Stone, Sharp Claw, venom sacs)
-- are placed by the host addon instead.
--
-- Subtype changes never need a CACHE_VERSION bump (subtypes are not
-- cached), but still bump MINOR in both library files.
--
-- ############################################################################

FC.SubtypeLists = {}

-- ============================================================================
-- Tailoring
-- ============================================================================

FC.SubtypeLists.RAW_CLOTH = {

    [2589]   = true, -- Linen Cloth
    [2592]   = true, -- Wool Cloth
    [4306]   = true, -- Silk Cloth
    [4338]   = true, -- Mageweave Cloth
    [14047]  = true, -- Runecloth
    [14256]  = true, -- Felcloth
    [14342]  = true, -- Mooncloth
}

FC.SubtypeLists.BOLT = {

    [2996]   = true, -- Bolt of Linen Cloth
    [2997]   = true, -- Bolt of Woolen Cloth
    [4305]   = true, -- Bolt of Silk Cloth
    [4339]   = true, -- Bolt of Mageweave
    [14048]  = true, -- Bolt of Runecloth
}

FC.SubtypeLists.THREAD = {

    [2320]   = true, -- Coarse Thread
    [2321]   = true, -- Fine Thread
    [4291]   = true, -- Silken Thread
    [8343]   = true, -- Heavy Silken Thread
    [14341]  = true, -- Rune Thread
}

FC.SubtypeLists.DYE = {

    [2324]   = true, -- Bleach
    [2325]   = true, -- Black Dye
    [2604]   = true, -- Red Dye
    [2605]   = true, -- Green Dye
    [4340]   = true, -- Gray Dye
    [4341]   = true, -- Yellow Dye
    [4342]   = true, -- Purple Dye
    [6260]   = true, -- Blue Dye
    [6261]   = true, -- Orange Dye
    [10290]  = true, -- Pink Dye
    [9210]   = true, -- Ghost Dye

    -- WoW Forever

    [249409] = true, -- Cerulean Dye
    [249430] = true, -- Magenta Dye
    [249431] = true, -- Viridian Dye
}

FC.SubtypeLists.SPIDERSILK = {

    [3182]   = true, -- Spider's Silk
    [4337]   = true, -- Thick Spider's Silk
    [10285]  = true, -- Shadow Silk
    [14227]  = true, -- Ironweb Spider Silk
}

-- ============================================================================
-- Leatherworking
-- ============================================================================

FC.SubtypeLists.RAW_LEATHER = {

    [2934]   = true, -- Ruined Leather Scraps
    [2318]   = true, -- Light Leather
    [2319]   = true, -- Medium Leather
    [4234]   = true, -- Heavy Leather
    [4304]   = true, -- Thick Leather
    [8170]   = true, -- Rugged Leather
    [12810]  = true, -- Enchanted Leather
    [5082]   = true, -- Thin Kodo Leather

    -- Season of Discovery / WoW Forever

    [213370] = true, -- Irradiated Leather Scraps
    [248825] = true, -- Fel Leather
    [249427] = true, -- Pristine Leather
}

FC.SubtypeLists.HIDE = {

    [783]    = true, -- Light Hide
    [4232]   = true, -- Medium Hide
    [4235]   = true, -- Heavy Hide
    [8169]   = true, -- Thick Hide
    [8171]   = true, -- Rugged Hide
    [4231]   = true, -- Cured Light Hide
    [4233]   = true, -- Cured Medium Hide
    [4236]   = true, -- Cured Heavy Hide
    [8172]   = true, -- Cured Thick Hide
    [15407]  = true, -- Cured Rugged Hide
    [4461]   = true, -- Raptor Hide
    [7428]   = true, -- Shadowcat Hide
    [8368]   = true, -- Thick Wolfhide

    -- WoW Forever

    [248824] = true, -- Fel Hide
    [249428] = true, -- Pristine Hide
}

-- Scales, feathers, rare leathers and carapaces.

FC.SubtypeLists.LEATHER_SPECIAL = {

    [5784]   = true, -- Slimy Murloc Scale
    [5785]   = true, -- Thick Murloc Scale
    [6470]   = true, -- Deviate Scale
    [6471]   = true, -- Perfect Deviate Scale
    [7286]   = true, -- Black Whelp Scale
    [7287]   = true, -- Red Whelp Scale
    [7392]   = true, -- Green Whelp Scale
    [8154]   = true, -- Scorpid Scale
    [8165]   = true, -- Worn Dragonscale
    [8167]   = true, -- Turtle Scale
    [15408]  = true, -- Heavy Scorpid Scale
    [15412]  = true, -- Green Dragonscale
    [15414]  = true, -- Red Dragonscale
    [15415]  = true, -- Blue Dragonscale
    [15416]  = true, -- Black Dragonscale
    [15417]  = true, -- Devilsaur Leather
    [15419]  = true, -- Warbear Leather
    [15422]  = true, -- Frostsaber Leather
    [15423]  = true, -- Chimera Leather
    [17012]  = true, -- Core Leather
    [5116]   = true, -- Long Tail Feather
    [4589]   = true, -- Long Elegant Feather
    [7072]   = true, -- Naga Scale
    [8168]   = true, -- Jet Black Feather
    [12607]  = true, -- Brilliant Chromatic Scale
    [15410]  = true, -- Scale of Onyxia
    [15420]  = true, -- Ironfeather
    [17967]  = true, -- Refined Scale of Onyxia
    [19767]  = true, -- Primal Bat Leather
    [19768]  = true, -- Primal Tiger Leather
    [20381]  = true, -- Dreamscale
    [20498]  = true, -- Silithid Chitin
    [20500]  = true, -- Light Silithid Carapace
    [20501]  = true, -- Heavy Silithid Carapace

    -- WoW Forever

    [249429] = true, -- Pristine Scale
}

FC.SubtypeLists.SALT = {

    [4289]   = true, -- Salt
    [8150]   = true, -- Deeprock Salt
    [15409]  = true, -- Refined Deeprock Salt
}

-- ============================================================================
-- Mining and Blacksmithing
-- ============================================================================

-- Gem-like items whose type is something else (kept with the gems).

FC.SubtypeLists.GEM = {

    [9262]   = true, -- Black Vitriol (type HERB)
    [4611]   = true, -- Blue Pearl (type PARTS)
}

FC.SubtypeLists.GRINDING = {

    [3470]   = true, -- Rough Grinding Stone
    [3478]   = true, -- Coarse Grinding Stone
    [3486]   = true, -- Heavy Grinding Stone
    [7966]   = true, -- Solid Grinding Stone
    [12644]  = true, -- Dense Grinding Stone
}

FC.SubtypeLists.SMITHING_REAGENT = {

    [2880]   = true, -- Weak Flux
    [3466]   = true, -- Strong Flux
    [18567]  = true, -- Elemental Flux
    [17010]  = true, -- Fiery Core
    [17011]  = true, -- Lava Core
    [22202]  = true, -- Small Obsidian Shard
    [22203]  = true, -- Large Obsidian Shard
}

-- ============================================================================
-- Engineering
-- ============================================================================

FC.SubtypeLists.ENGINEERING_PART = {

    [814]    = true, -- Flask of Oil
    [4359]   = true, -- Handful of Copper Bolts
    [4361]   = true, -- Copper Tube
    [4363]   = true, -- Copper Modulator
    [4371]   = true, -- Bronze Tube
    [4375]   = true, -- Whirring Bronze Gizmo
    [4382]   = true, -- Bronze Framework
    [4387]   = true, -- Iron Strut
    [7191]   = true, -- Fused Wiring
    [10558]  = true, -- Gold Power Core
    [10559]  = true, -- Mithril Tube
    [10560]  = true, -- Unstable Trigger
    [10561]  = true, -- Mithril Casing
    [15994]  = true, -- Thorium Widget
    [4389]   = true, -- Gyrochronatom
    [4399]   = true, -- Wooden Stock
    [4400]   = true, -- Heavy Stock
    [4404]   = true, -- Silver Contact
    [7071]   = true, -- Iron Buckle
    [9060]   = true, -- Inlaid Mithril Cylinder
    [9061]   = true, -- Goblin Rocket Fuel
    [10647]  = true, -- Engineer's Ink
    [16000]  = true, -- Thorium Tube
    [16006]  = true, -- Delicate Arcanite Converter
    [18631]  = true, -- Truesilver Transformer

    -- Season of Discovery / WoW Forever
    -- (Gears, Gnomeregan Fallout, Sandpaper, Golem Isospring)

    [213381] = true,
    [213383] = true,
    [215430] = true,
    [249432] = true,
    [255007] = true,

    -- SAF-T / EZ-Thro parts

    [260784] = true,
    [260794] = true,
    [260796] = true,
    [260799] = true,
    [260801] = true,
    [260804] = true,
    [260808] = true,
    [260813] = true,
    [260815] = true,
}

FC.SubtypeLists.POWDER = {

    [4357]   = true, -- Rough Blasting Powder
    [4364]   = true, -- Coarse Blasting Powder
    [4377]   = true, -- Heavy Blasting Powder
    [10505]  = true, -- Solid Blasting Powder
    [15992]  = true, -- Dense Blasting Powder
}

-- Radiation Bombs, EZ-Splode Blasting Charge

FC.SubtypeLists.EXPLOSIVE = {

    [215127] = true,
    [215168] = true,
    [221325] = true,
}

-- ============================================================================
-- Alchemy
-- ============================================================================

FC.SubtypeLists.VIAL = {

    [3371]   = true, -- Empty Vial
    [3372]   = true, -- Leaded Vial
    [8925]   = true, -- Crystal Vial
    [18256]  = true, -- Imbued Vial
}

FC.SubtypeLists.ALCHEMY_REAGENT = {

    -- Fish

    [6358]   = true, -- Oily Blackmouth
    [6359]   = true, -- Firefin Snapper
    [13422]  = true, -- Stonescale Eel
    [13757]  = true, -- Lightning Eel
    [251524] = true, -- Whimsyfin

    -- Oils and acids

    [6370]   = true, -- Blackmouth Oil
    [6371]   = true, -- Fire Oil
    [13423]  = true, -- Stonescale Oil
    [249410] = true, -- Sulfuric Acid
    [18512]  = true, -- Larval Acid

    -- Mojo, runes and others

    [4402]   = true, -- Small Flame Sac
    [8151]   = true, -- Flask of Mojo
    [8152]   = true, -- Flask of Big Mojo
    [12804]  = true, -- Powerful Mojo
    [19943]  = true, -- Massive Mojo
    [12662]  = true, -- Demonic Rune
    [20520]  = true, -- Dark Rune
    [213371] = true, -- Crate of Tainted Gniodine Solution
}

-- ============================================================================
-- Enchanting
-- ============================================================================

FC.SubtypeLists.DUST = {

    [10940]  = true, -- Strange Dust
    [11083]  = true, -- Soul Dust
    [11137]  = true, -- Vision Dust
    [11176]  = true, -- Dream Dust
    [16204]  = true, -- Illusion Dust
}

FC.SubtypeLists.ESSENCE = {

    [10938]  = true, -- Lesser Magic Essence
    [10939]  = true, -- Greater Magic Essence
    [10998]  = true, -- Lesser Astral Essence
    [11082]  = true, -- Greater Astral Essence
    [11134]  = true, -- Lesser Mystic Essence
    [11135]  = true, -- Greater Mystic Essence
    [11174]  = true, -- Lesser Nether Essence
    [11175]  = true, -- Greater Nether Essence
    [16202]  = true, -- Lesser Eternal Essence
    [16203]  = true, -- Greater Eternal Essence
}

FC.SubtypeLists.SHARD = {

    [10978]  = true, -- Small Glimmering Shard
    [11084]  = true, -- Large Glimmering Shard
    [11138]  = true, -- Small Glowing Shard
    [11139]  = true, -- Large Glowing Shard
    [11177]  = true, -- Small Radiant Shard
    [11178]  = true, -- Large Radiant Shard
    [14343]  = true, -- Small Brilliant Shard
    [14344]  = true, -- Large Brilliant Shard
    [20725]  = true, -- Nexus Crystal
}

FC.SubtypeLists.ROD = {

    [6217]   = true, -- Copper Rod
    [6338]   = true, -- Silver Rod
    [11128]  = true, -- Golden Rod
    [11144]  = true, -- Truesilver Rod
    [16206]  = true, -- Arcanite Rod

    [6218]   = true, -- Runed Copper Rod
    [6339]   = true, -- Runed Silver Rod
    [11130]  = true, -- Runed Golden Rod
    [11145]  = true, -- Runed Truesilver Rod
    [16207]  = true, -- Runed Arcanite Rod
}

-- Mote of Magic, Crude Wax Effigy, Luminous Residue, Malleable Essence,
-- Hexed Pendant (WoW Forever)

FC.SubtypeLists.ENCHANTING_REAGENT = {

    [247786] = true,
    [247883] = true,
    [247884] = true,
    [274030] = true,
    [275724] = true,
}

-- ============================================================================
-- Cooking
-- ============================================================================

-- Raw meat, fish, eggs and clams.

FC.SubtypeLists.MEAT = {

    [723]    = true, [729]    = true, [730]    = true, [731]    = true,
    [769]    = true, [1015]   = true, [1080]   = true, [1081]   = true,
    [1468]   = true, [2251]   = true, [2296]   = true, [2672]   = true,
    [2673]   = true, [2674]   = true, [2675]   = true, [2677]   = true,
    [2886]   = true, [2924]   = true, [3172]   = true, [3173]   = true,
    [3174]   = true, [3404]   = true, [3667]   = true, [3685]   = true,
    [3712]   = true, [3730]   = true, [3731]   = true, [4603]   = true,
    [4655]   = true, [5465]   = true, [5466]   = true, [5467]   = true,
    [5468]   = true, [5469]   = true, [5470]   = true, [5471]   = true,
    [5503]   = true, [5504]   = true, [5523]   = true, [5524]   = true,
    [6289]   = true, [6291]   = true, [6303]   = true, [6308]   = true,
    [6317]   = true, [6361]   = true, [6362]   = true, [6889]   = true,
    [7973]   = true, [7974]   = true, [8365]   = true, [8959]   = true,
    [12037]  = true, [12184]  = true, [12202]  = true, [12203]  = true,
    [12204]  = true, [12205]  = true, [12206]  = true, [12207]  = true,
    [12208]  = true, [12223]  = true, [13754]  = true, [13756]  = true,
    [13758]  = true, [13759]  = true, [13760]  = true, [13888]  = true,
    [13889]  = true, [15874]  = true, [20424]  = true, [21024]  = true,
    [21071]  = true, [21153]  = true, [273295] = true,
}

FC.SubtypeLists.SPICE = {

    [2678]   = true, -- Mild Spices
    [2692]   = true, -- Hot Spices
    [3713]   = true, -- Soothing Spices

    -- Simple Flour, Holy Salts, Exquisite Spices

    [10284]  = true,
    [239016] = true,
    [239017] = true,
}

-- ============================================================================
-- Miscellaneous
-- ============================================================================

FC.SubtypeLists.WOOD = {

    [4470]   = true, -- Simple Wood
    [11291]  = true, -- Star Wood
    [272941] = true, -- Thick Logs
}

-- First Aid finished products (type NEVER: never mailed, but banked).

FC.SubtypeLists.FIRST_AID = {

    [255715] = true, -- Potent Anti-Venom
    [255716] = true, -- Simple Poultice
    [255717] = true, -- Clever Poultice
    [255718] = true, -- Superior Poultice
    [255719] = true, -- Powerful Poultice
    [255720] = true, -- Woolen Tourniquet
    [255721] = true, -- Leather Tourniquet
    [255722] = true, -- Surgical Tourniquet
}
