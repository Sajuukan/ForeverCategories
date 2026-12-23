-- ============================================================================
-- ForeverCategories
-- ForeverCategories.lua
--
-- Shared material-type engine for Mailbox Forever and Bank-it Forever.
-- Ships as its own addon folder (ForeverCategories); both addons list it
-- under ## Dependencies and include it in their zips. See UPKEEP.md.
-- LibStub still guards versions, in case an older addon release with an
-- embedded copy is installed alongside.
--
-- Answers these questions:
--
--   GetItemType     what material type is this item? (Mailbox Forever's
--                   categories; one type per item)
--   GetItemSubtype  which finer group is it in? (Bolts, Hides, Dust...;
--                   used by Bank-it Forever's buttons; most items have none)
--   GetItemTier     base material, refined material or profession reagent?
--   GetItemUses     which professions' recipes use it, and how many?
--   GetItemMainProfession  which profession has most (60%+) of its recipes?
--
-- The last three come from ItemUses.lua (generated from the game's recipe
-- tables; MINOR 5).
--
-- Type Resolution Order:
--
--   1. User Override
--   2. Cache
--   3. Curated Item Lists (ItemLists.lua)
--   4. Metadata Detection (classID|subclassID)
--   5. Name Rules (Disenchant, Waylaid, Ore, Bars, Stone, Raw)
--   6. Unknown Tracking
--
-- Subtypes come only from the curated subtype lists (ItemLists.lua). An
-- override that changes an item's type also drops its subtype.
--
-- Hosts:
--
--   The library owns no saved data. Each host addon passes a table from its
--   own SavedVariables to FC:Initialize(db). Several hosts may register
--   (Mailbox Forever and Bank-it Forever loaded together):
--
--     Overrides     Every host keeps a full copy. At each Initialize the
--                   copies of the hosts that share overrides are merged
--                   (newest change wins, using db.OverrideTimes) and written
--                   back to each of them, so either addon works alone. A
--                   host that turns sharing off (view:SetShareOverrides)
--                   keeps its own copy. FC:GetView(db) gives one host's view.
--     Cache         Written to every host; read from the first host.
--     UnknownItems  Written only to hosts that track unknowns.
--
-- Every change to this library bumps MINOR here and in ItemLists.lua, and
-- ## Version in ForeverCategories.toc (1.0.<MINOR>).
-- ============================================================================

local addonName, ns = ...

local MAJOR, MINOR = "ForeverCategories-1.0", 5

local FC = LibStub:NewLibrary(MAJOR, MINOR)

-- A same or newer copy is already loaded.
if not FC then
    return
end

-- ============================================================================
-- Constants
-- ============================================================================

-- Bump when a curated list moves an item to a different type, so cached
-- answers are rebuilt.
FC.CACHE_VERSION = 8

-- Material type IDs. Frozen: saved overrides and caches store these
-- strings, so new types only add IDs.
FC.TYPE = {

    CLOTH      = "CLOTH",
    LEATHER    = "LEATHER",
    HERB       = "HERB",
    ENCHANT    = "ENCHANT",
    DISENCHANT = "DISENCHANT",
    PARTS      = "PARTS",
    ORE        = "ORE",
    BARS       = "BARS",
    STONE      = "STONE",
    GEMS       = "GEMS",
    ELEMENTAL  = "ELEMENTAL",
    COOKING    = "COOKING",
    FISHING    = "FISHING",
    REPUTATION = "REPUTATION",
    WAYLAID    = "WAYLAID",
    MISC       = "MISC",

    -- Added in MINOR 5 (First Aid button in Mailbox Forever).
    FIRST_AID  = "FIRST_AID",

    -- Known item that no profession uses, or one the player excluded.
    NEVER      = "NEVER",

}

-- Profession keys used by FC.ItemUses (ItemUses.lua). Frozen English keys,
-- like TYPE: hosts translate them for display.
FC.PROFESSION = {

    ALCHEMY        = "Alchemy",
    BLACKSMITHING  = "Blacksmithing",
    COOKING        = "Cooking",
    ENCHANTING     = "Enchanting",
    ENGINEERING    = "Engineering",
    FIRST_AID      = "First Aid",
    FISHING        = "Fishing",
    HERBALISM      = "Herbalism",
    LEATHERWORKING = "Leatherworking",
    MINING         = "Mining",
    SKINNING       = "Skinning",
    TAILORING      = "Tailoring",

}

-- Item tiers (FC.ItemUses). Frozen like TYPE.
FC.TIER = {

    BASE    = "BASE",     -- gathered or dropped (Copper Ore, Linen Cloth)
    REFINED = "REFINED",  -- made from a base material (Copper Bar)
    REAGENT = "REAGENT",  -- bought or crafted to support recipes (Empty Vial)

}

-- A profession is an item's main user when it has at least this share of
-- the item's recipes.
FC.MAIN_USER_SHARE = 0.6

-- Subtype IDs: finer groups inside (or across) types. Frozen like TYPE.
-- An item has at most one subtype. Hosts decide what each subtype feeds.
FC.SUBTYPE = {

    -- Tailoring

    RAW_CLOTH          = "RAW_CLOTH",
    BOLT               = "BOLT",
    THREAD             = "THREAD",
    DYE                = "DYE",
    SPIDERSILK         = "SPIDERSILK",

    -- Leatherworking

    RAW_LEATHER        = "RAW_LEATHER",
    HIDE               = "HIDE",
    LEATHER_SPECIAL    = "LEATHER_SPECIAL",
    SALT               = "SALT",

    -- Mining and Blacksmithing

    GEM                = "GEM",
    GRINDING           = "GRINDING",
    SMITHING_REAGENT   = "SMITHING_REAGENT",

    -- Engineering

    ENGINEERING_PART   = "ENGINEERING_PART",
    POWDER             = "POWDER",
    EXPLOSIVE          = "EXPLOSIVE",

    -- Alchemy

    VIAL               = "VIAL",
    ALCHEMY_REAGENT    = "ALCHEMY_REAGENT",

    -- Enchanting

    DUST               = "DUST",
    ESSENCE            = "ESSENCE",
    SHARD              = "SHARD",
    ROD                = "ROD",
    ENCHANTING_REAGENT = "ENCHANTING_REAGENT",

    -- Cooking

    MEAT               = "MEAT",
    SPICE              = "SPICE",

    -- Miscellaneous

    WOOD               = "WOOD",
    FIRST_AID          = "FIRST_AID",

}

local TYPE = FC.TYPE

local SECONDS_PER_DAY = 86400

-- Remembered override clears are dropped after this long. A clear older
-- than this can come back if the other addon was disabled the whole time.
local OVERRIDE_CLEAR_KEEP_DAYS = 365

local ITEM_CLASS_WEAPON      = 2
local ITEM_CLASS_ARMOR       = 4
local ITEM_CLASS_TRADE_GOODS = 7

local TRADE_GOODS_METAL_STONE = 7

-- Only these item classes are tracked as unknown: they may be materials.
-- Gear, consumables, recipes, bags, quest items and the like never need a
-- material type, so they would only clutter the unknown list.
local UNKNOWN_TRACKED_CLASSES = {

    [3] = true, -- Gem
    [5] = true, -- Reagent
    [7] = true, -- Trade Goods

}

-- ============================================================================
-- Item Data
-- ============================================================================

local function GetItemInfo(itemID)

    if not C_Item or
       not C_Item.GetItemInfo then

        return nil

    end

    return C_Item.GetItemInfo(itemID)

end

-- ----------------------------------------------------------------------------
-- Item Class IDs
-- ----------------------------------------------------------------------------
--
-- Returns classID, subclassID (locale-independent).
-- Prefers GetItemInfoInstant, which works before the item is cached.
--
-- ----------------------------------------------------------------------------

local function GetItemClassIDs(itemID)

    if not itemID or
       not C_Item then

        return nil

    end

    if C_Item.GetItemInfoInstant then

        local _, _, _, _, _,
              classID,
              subclassID =
            C_Item.GetItemInfoInstant(
                itemID
            )

        if classID then
            return classID, subclassID
        end

    end

    if C_Item.GetItemInfo then

        local _, _, _, _, _, _, _, _, _, _, _,
              classID,
              subclassID =
            C_Item.GetItemInfo(
                itemID
            )

        return classID, subclassID

    end

end

-- ============================================================================
-- Hosts
-- ============================================================================
--
-- FC.hosts: { { db = <table>, trackUnknown = <bool>, share = <bool> }, ... }
-- in the order the hosts initialized. FC.db is the first host's table (used
-- for reads of the cache, and by the older calls on FC itself).
--
-- share: whether this host's overrides are shared with the other sharing
-- hosts (newest change wins). nil counts as true (hosts registered by an
-- older copy of the library always shared).
--
-- Kept across library upgrades (a newer copy loading later reuses FC).
--
-- ============================================================================

FC.hosts = FC.hosts or {}

-- Upgrade from MINOR 2 (one host, no hosts list): register that host.
if FC.db and
   #FC.hosts == 0 then

    FC.db.OverrideTimes =
        FC.db.OverrideTimes or {}

    FC.hosts[1] = {

        db           = FC.db,

        trackUnknown = true,

    }

end

-- ----------------------------------------------------------------------------
-- Merge Overrides
-- ----------------------------------------------------------------------------
--
-- For every item any host knows about (set or cleared), keeps the newest
-- change. Overrides from before OverrideTimes existed count as time 0.
-- The result is written into every host's tables in place, so code that
-- reads db.Overrides directly keeps working.
--
-- ----------------------------------------------------------------------------

local function IsSharing(host)

    return host.share ~= false

end

local function MergeOverrides()

    local merged      = {}
    local mergedTimes = {}

    local function Consider(
        itemID,
        typeID,
        stamp
    )

        if mergedTimes[itemID] == nil or
           stamp > mergedTimes[itemID] then

            merged[itemID]      = typeID
            mergedTimes[itemID] = stamp

        end

    end

    -- Hosts that are not sharing keep their own overrides, untouched.

    local sharing = {}

    for _, host in ipairs(
        FC.hosts
    ) do

        if IsSharing(host) then

            table.insert(
                sharing,
                host
            )

        end

    end

    for _, host in ipairs(
        sharing
    ) do

        local overrides = host.db.Overrides
        local times     = host.db.OverrideTimes

        for itemID, typeID in pairs(
            overrides
        ) do

            Consider(
                itemID,
                typeID,
                times[itemID] or 0
            )

        end

        -- A time with no override is a remembered clear.

        for itemID, stamp in pairs(
            times
        ) do

            if overrides[itemID] == nil then

                Consider(
                    itemID,
                    nil,
                    stamp
                )

            end

        end

    end

    -- Forget old clears.

    local oldestClear =
        time() - OVERRIDE_CLEAR_KEEP_DAYS * SECONDS_PER_DAY

    for itemID, stamp in pairs(
        mergedTimes
    ) do

        if merged[itemID] == nil and
           stamp < oldestClear then

            mergedTimes[itemID] = nil

        end

    end

    for _, host in ipairs(
        sharing
    ) do

        local overrides = host.db.Overrides
        local times     = host.db.OverrideTimes

        for itemID in pairs(overrides) do
            overrides[itemID] = nil
        end

        for itemID in pairs(times) do
            times[itemID] = nil
        end

        for itemID, typeID in pairs(merged) do
            overrides[itemID] = typeID
        end

        for itemID, stamp in pairs(mergedTimes) do
            times[itemID] = stamp
        end

    end

end

-- ============================================================================
-- Setup and Callbacks
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Data Changed Callbacks
-- ----------------------------------------------------------------------------
--
-- Called after overrides or the cache change, so hosts can refresh counts.
-- owner is any key (usually the addon table); registering again replaces.
--
-- ----------------------------------------------------------------------------

FC.callbacks = FC.callbacks or {}

function FC:RegisterCallback(
    owner,
    handler
)

    self.callbacks[owner] = handler

end

local function FireDataChanged()

    for _, handler in pairs(
        FC.callbacks
    ) do

        handler()

    end

end

-- ----------------------------------------------------------------------------
-- Initialize
-- ----------------------------------------------------------------------------
--
-- db: a table from the host addon's SavedVariables. Missing tables are
-- created. If the cache was built by an older list version it is cleared.
--
-- options (optional):
--   trackUnknown    false = never write UnknownItems to this host
--                   (default true)
--   shareOverrides  false = this host keeps its own overrides, not shared
--                   with the other host. Default: the host's saved choice
--                   (db.ShareOverrides), else true. See SetShareOverrides.
--
-- When another host is already registered, overrides are merged and the
-- data-changed callbacks fire.
--
-- Returns true when this host's cache was rebuilt (so the host can tell
-- the player).
--
-- ----------------------------------------------------------------------------

function FC:Initialize(
    db,
    options
)

    local trackUnknown =
        not (options and options.trackUnknown == false)

    -- Saved in the host's own table (db.ShareOverrides = false when off),
    -- unless the host passes the option.

    local share

    if options and options.shareOverrides ~= nil then
        share = options.shareOverrides and true or false
    else
        share = db.ShareOverrides ~= false
    end

    if share then
        db.ShareOverrides = nil
    else
        db.ShareOverrides = false
    end

    -- Already registered (a host calling twice): nothing to do.

    for _, host in ipairs(
        self.hosts
    ) do

        if host.db == db then
            return false
        end

    end

    db.Cache         = db.Cache or {}
    db.Overrides     = db.Overrides or {}
    db.OverrideTimes = db.OverrideTimes or {}

    if trackUnknown then

        db.UnknownItems = db.UnknownItems or {}

        -- Drop unknown entries from item classes that are no longer tracked.

        for itemID in pairs(
            db.UnknownItems
        ) do

            local classID =
                GetItemClassIDs(
                    itemID
                )

            if classID and
               not UNKNOWN_TRACKED_CLASSES[classID] then

                db.UnknownItems[itemID] = nil

            end

        end

    end

    db.CacheVersion =
        db.CacheVersion or FC.CACHE_VERSION

    local rebuilt = false

    if db.CacheVersion ~= FC.CACHE_VERSION then

        db.Cache = {}

        db.CacheVersion = FC.CACHE_VERSION

        rebuilt = true

    end

    table.insert(
        self.hosts,
        {
            db           = db,
            trackUnknown = trackUnknown,
            share        = share,
        }
    )

    self.db = self.db or db

    MergeOverrides()

    if #self.hosts > 1 then
        FireDataChanged()
    end

    return rebuilt

end

-- ============================================================================
-- Cache
-- ============================================================================

-- Each entry: { category = "ORE", lastSeen = <time()> }.
-- lastSeen is refreshed at most once a day to keep writes cheap.
-- Read from the first host; written to every host.

local function GetCachedType(itemID)

    local entry =
        FC.db.Cache[itemID]

    if not entry then
        return nil
    end

    local now = time()

    if not entry.lastSeen or
       (now - entry.lastSeen) > SECONDS_PER_DAY then

        for _, host in ipairs(
            FC.hosts
        ) do

            local hostEntry =
                host.db.Cache[itemID]

            if hostEntry then
                hostEntry.lastSeen = now
            end

        end

    end

    return entry.category

end

local function SetCachedType(
    itemID,
    typeID
)

    local now = time()

    for _, host in ipairs(
        FC.hosts
    ) do

        host.db.Cache[itemID] = {

            category = typeID,

            lastSeen = now,

        }

    end

end

-- ----------------------------------------------------------------------------
-- Trim
-- ----------------------------------------------------------------------------
--
-- Drops entries not seen in maxAgeDays, in every host's cache. Entries from
-- older versions (no lastSeen) are stamped now, so they get the full
-- period. Returns the number of entries removed.
--
-- ----------------------------------------------------------------------------

function FC:TrimCache(maxAgeDays)

    local now = time()

    local maxAge =
        maxAgeDays * SECONDS_PER_DAY

    local removed = 0

    for _, host in ipairs(
        self.hosts
    ) do

        local cache = host.db.Cache

        for itemID, entry in pairs(
            cache
        ) do

            if type(entry) ~= "table" then

                cache[itemID] = nil

                removed = removed + 1

            elseif not entry.lastSeen then

                entry.lastSeen = now

            elseif (now - entry.lastSeen) > maxAge then

                cache[itemID] = nil

                removed = removed + 1

            end

        end

    end

    return removed

end

function FC:ClearCache()

    for _, host in ipairs(
        self.hosts
    ) do

        host.db.Cache = {}

    end

    FireDataChanged()

end

-- ============================================================================
-- Curated Item Lists
-- ============================================================================
--
-- Checked in this order; the first list containing the item wins.
--
-- ============================================================================

local LIST_ORDER = {

    "ENCHANT",
    "CLOTH",
    "PARTS",
    "GEMS",
    "HERB",
    "ELEMENTAL",
    "LEATHER",
    "ORE",
    "BARS",
    "STONE",
    "COOKING",
    "FISHING",
    "REPUTATION",
    "WAYLAID",
    "MISC",

}

local function CheckItemLists(itemID)

    local lists = FC.ItemLists

    if not lists then
        return nil
    end

    for _, typeID in ipairs(
        LIST_ORDER
    ) do

        local list = lists[typeID]

        if list and list[itemID] then
            return TYPE[typeID]
        end

    end

    -- Known items that should never be sent anywhere (not "unknown" either)

    if lists.IGNORE and lists.IGNORE[itemID] then
        return TYPE.NEVER
    end

    return nil

end

-- ============================================================================
-- Metadata Detection
-- ============================================================================
--
-- Maps Blizzard "classID|subclassID" to a type.
-- Numeric IDs are locale-independent.
--
-- All IDs verified in game (analyzepatterns + GetItemSubClassInfo).
--
-- Intentionally NOT mapped:
--   7|7  Metal & Stone  (Ore / Bars / Stone still need name rules)
--   7|11 Other          (too broad; Waylaid overlaps)
--   12|0 Quest          (too broad; Reputation stays curated)
--
-- ============================================================================

FC.METADATA_TYPE_MAP = {

    ["7|1"]  = TYPE.PARTS,
    ["7|5"]  = TYPE.CLOTH,
    ["7|6"]  = TYPE.LEATHER,
    ["7|8"]  = TYPE.COOKING,
    ["7|9"]  = TYPE.HERB,
    ["7|10"] = TYPE.ELEMENTAL,
    ["7|12"] = TYPE.ENCHANT,

}

local function DetectMetadataType(itemID)

    local classID,
          subclassID =
        GetItemClassIDs(
            itemID
        )

    if not classID then
        return nil
    end

    return FC.METADATA_TYPE_MAP[
        tostring(classID) ..
        "|" ..
        tostring(subclassID)
    ]

end

-- ============================================================================
-- Name Rules
-- ============================================================================
--
-- Only handles what metadata cannot:
--
--   Disenchant  quality 2+ Armor / Weapon
--   Ore / Bars / Stone  Metal & Stone (7|7) items only: they share one item
--                       type, so names decide. Other items whose names end
--                       in Ore / Bar / Stone (sharpening stones, weightstones
--                       and other finished products) are left alone.
--   Raw         Raw cooking ingredients outside Trade Goods|Cooking
--   Waylaid     New Waylaid crates / supplies not yet in the curated list
--
-- NOTE: these rules match ENGLISH item names, so they only work on English
-- clients. They are a fallback for items not yet in the curated lists;
-- other languages rely on the curated ID lists.
--
-- ============================================================================

local function EndsWith(text, suffix)

    return string.sub(
        text,
        -string.len(suffix)
    ) == suffix

end

local function DetectNameRuleType(itemID)

    local name,
          _,
          quality =
        GetItemInfo(itemID)

    if not name then
        return nil
    end

    -- -----------------------------------------------------------------------
    -- Disenchant
    --
    -- Uncommon (green) or better Weapon / Armor.
    -- Class IDs verified on WoW Forever: 2 = Weapon, 4 = Armor.
    -- -----------------------------------------------------------------------

    local classID,
          subclassID =
        GetItemClassIDs(
            itemID
        )

    if quality and
       quality >= 2 and
       (
           classID == ITEM_CLASS_WEAPON or
           classID == ITEM_CLASS_ARMOR
       ) then

        return TYPE.DISENCHANT

    end

    -- -----------------------------------------------------------------------
    -- Waylaid Supplies
    --
    -- Catches new "Waylaid Crate: ..." / "Waylaid Supplies: ..." items
    -- without needing every item ID in the curated list.
    -- -----------------------------------------------------------------------

    if string.sub(name, 1, 8) == "Waylaid " then
        return TYPE.WAYLAID
    end

    -- -----------------------------------------------------------------------
    -- Ore, Bars, Stone
    --
    -- Metal & Stone (Trade Goods 7|7) only.
    -- -----------------------------------------------------------------------

    if classID == ITEM_CLASS_TRADE_GOODS and
       subclassID == TRADE_GOODS_METAL_STONE then

        if EndsWith(name, " Ore") then
            return TYPE.ORE
        end

        if EndsWith(name, " Bar") then
            return TYPE.BARS
        end

        if EndsWith(name, " Stone") then
            return TYPE.STONE
        end

    end

    -- -----------------------------------------------------------------------
    -- Cooking (Raw ingredients)
    -- -----------------------------------------------------------------------

    if string.sub(name, 1, 4) == "Raw " then
        return TYPE.COOKING
    end

    return nil

end

-- ============================================================================
-- Natural Type
-- ============================================================================
--
-- The item's type ignoring any user override: cache, then curated lists,
-- metadata and name rules. Curated lists are deliberate and always win;
-- metadata (item type IDs) beats name guesses.
--
-- trackUnknown = true records unresolved possible materials in the hosts
-- that track unknowns (and removes resolved items from those lists).
--
-- ============================================================================

local function ResolveNaturalType(
    itemID,
    trackUnknown
)

    local typeID =
        GetCachedType(itemID)

    if typeID then
        return typeID
    end

    typeID =
        CheckItemLists(itemID) or
        DetectMetadataType(itemID) or
        DetectNameRuleType(itemID)

    if typeID then

        SetCachedType(
            itemID,
            typeID
        )

        if trackUnknown then

            for _, host in ipairs(
                FC.hosts
            ) do

                if host.trackUnknown then
                    host.db.UnknownItems[itemID] = nil
                end

            end

        end

        return typeID

    end

    if not trackUnknown then
        return nil
    end

    --------------------------------------------------------------------------
    -- Unknown Tracking
    --
    -- Only possible materials are tracked (UNKNOWN_TRACKED_CLASSES); old
    -- entries for anything else are removed. name is nil until the client
    -- has the item cached.
    --------------------------------------------------------------------------

    local classID =
        GetItemClassIDs(
            itemID
        )

    local tracked =
        UNKNOWN_TRACKED_CLASSES[classID]

    for _, host in ipairs(
        FC.hosts
    ) do

        if host.trackUnknown then

            if tracked then

                host.db.UnknownItems[itemID] = {

                    name = GetItemInfo(itemID),

                }

            else

                host.db.UnknownItems[itemID] = nil

            end

        end

    end

    return nil

end

-- ============================================================================
-- Subtype Index
-- ============================================================================
--
-- itemID -> subtype, built from FC.SubtypeLists the first time it is
-- needed (and again if a newer ItemLists.lua replaced the lists).
-- If an item is in more than one list, the first list in SUBTYPE_ORDER
-- wins.
--
-- ============================================================================

local SUBTYPE_ORDER = {

    "RAW_CLOTH",
    "BOLT",
    "THREAD",
    "DYE",
    "SPIDERSILK",
    "RAW_LEATHER",
    "HIDE",
    "LEATHER_SPECIAL",
    "SALT",
    "GEM",
    "GRINDING",
    "SMITHING_REAGENT",
    "ENGINEERING_PART",
    "POWDER",
    "EXPLOSIVE",
    "VIAL",
    "ALCHEMY_REAGENT",
    "DUST",
    "ESSENCE",
    "SHARD",
    "ROD",
    "ENCHANTING_REAGENT",
    "MEAT",
    "SPICE",
    "WOOD",
    "FIRST_AID",

}

local subtypeIndex       = nil
local subtypeIndexSource = nil

local function GetSubtypeIndex()

    local lists = FC.SubtypeLists

    if not lists then
        return nil
    end

    if subtypeIndexSource == lists then
        return subtypeIndex
    end

    subtypeIndex = {}

    for index = #SUBTYPE_ORDER, 1, -1 do

        local subtypeID =
            SUBTYPE_ORDER[index]

        for itemID in pairs(
            lists[subtypeID] or {}
        ) do

            subtypeIndex[itemID] = subtypeID

        end

    end

    subtypeIndexSource = lists

    return subtypeIndex

end

-- ============================================================================
-- Public API
-- ============================================================================
--
-- Two ways to call:
--
--   FC:GetItemType(itemID) ...     the first host's view (older calls; kept
--                                  so existing code keeps working)
--   local view = FC:GetView(db)    one host's view: its own overrides when
--   view:GetItemType(itemID) ...   it is not sharing them
--
-- Types, subtypes and the cache are the same for every host; only
-- overrides can differ.
--
-- ============================================================================

local function FindHost(db)

    for _, host in ipairs(
        FC.hosts
    ) do

        if host.db == db then
            return host
        end

    end

    return nil

end

-- The hosts a change by `host` is written to: every sharing host when it
-- shares, else only itself.

local function WriteTargets(host)

    if not IsSharing(host) then
        return { host }
    end

    local targets = {}

    for _, other in ipairs(
        FC.hosts
    ) do

        if IsSharing(other) then

            table.insert(
                targets,
                other
            )

        end

    end

    return targets

end

-- ----------------------------------------------------------------------------
-- Host Reads
-- ----------------------------------------------------------------------------

local function HostGetItemType(
    host,
    itemID
)

    if not itemID then
        return nil
    end

    local override =
        host.db.Overrides[itemID]

    if override then
        return override
    end

    return ResolveNaturalType(
        itemID,
        true
    )

end

-- True when the item has an override that changes its type. An override
-- that matches the item's natural type does not count.

local function HostIsTypeOverridden(
    host,
    itemID
)

    local override =
        itemID and
        host.db.Overrides[itemID]

    if not override then
        return false
    end

    return override ~=
        ResolveNaturalType(
            itemID,
            false
        )

end

-- A SUBTYPE ID, or nil. Independent of the item's type, except that an
-- override that changes the type removes the subtype.

local function HostGetItemSubtype(
    host,
    itemID
)

    if not itemID then
        return nil
    end

    local index =
        GetSubtypeIndex()

    local subtypeID =
        index and
        index[itemID]

    if not subtypeID then
        return nil
    end

    if HostIsTypeOverridden(host, itemID) then
        return nil
    end

    return subtypeID

end

-- ----------------------------------------------------------------------------
-- Host Overrides
-- ----------------------------------------------------------------------------
--
-- An override always wins. typeID may be any TYPE ID, including TYPE.NEVER.
-- Every change is time-stamped for merging.
--
-- ----------------------------------------------------------------------------

local function HostSetItemOverride(
    host,
    itemID,
    typeID
)

    if not itemID or
       not typeID then

        return

    end

    local now = time()

    for _, target in ipairs(
        WriteTargets(host)
    ) do

        target.db.Overrides[itemID]     = typeID
        target.db.OverrideTimes[itemID] = now

        -- An overridden item is never "unknown".

        if target.trackUnknown then
            target.db.UnknownItems[itemID] = nil
        end

    end

    FireDataChanged()

end

-- Returns true if the item had an override.

local function HostClearItemOverride(
    host,
    itemID
)

    if not itemID then
        return false
    end

    local hadOverride =
        host.db.Overrides[itemID] ~= nil

    local now = time()

    for _, target in ipairs(
        WriteTargets(host)
    ) do

        target.db.Overrides[itemID] = nil

        -- Remember the clear so a stale copy can't bring it back.

        if hadOverride then
            target.db.OverrideTimes[itemID] = now
        end

    end

    FireDataChanged()

    return hadOverride

end

-- Returns the number of overrides removed.

local function HostClearAllItemOverrides(host)

    local count = 0

    for _ in pairs(
        host.db.Overrides
    ) do

        count = count + 1

    end

    local now = time()

    for _, target in ipairs(
        WriteTargets(host)
    ) do

        local overrides = target.db.Overrides

        for itemID in pairs(
            overrides
        ) do

            target.db.OverrideTimes[itemID] = now

            overrides[itemID] = nil

        end

    end

    FireDataChanged()

    return count

end

-- ----------------------------------------------------------------------------
-- Host Sharing
-- ----------------------------------------------------------------------------
--
-- Turning sharing on merges this host's overrides with the other sharing
-- hosts (newest change wins). Turning it off keeps its current overrides
-- (the shared set at that moment) as its own copy from then on.
--
-- ----------------------------------------------------------------------------

local function HostSetShareOverrides(
    host,
    share
)

    share = share and true or false

    if IsSharing(host) == share then
        return
    end

    host.share = share

    if share then
        host.db.ShareOverrides = nil
    else
        host.db.ShareOverrides = false
    end

    if share then
        MergeOverrides()
    end

    FireDataChanged()

end

-- ----------------------------------------------------------------------------
-- Views
-- ----------------------------------------------------------------------------
--
-- FC:GetView(db) returns the view for the host registered with db (by
-- Initialize), or nil. The view has the same override and type calls as
-- FC, plus IsSharingOverrides and SetShareOverrides.
--
-- ----------------------------------------------------------------------------

local VIEW_METHODS = {

    GetItemType            = HostGetItemType,
    IsTypeOverridden       = HostIsTypeOverridden,
    GetItemSubtype         = HostGetItemSubtype,
    SetItemOverride        = HostSetItemOverride,
    ClearItemOverride      = HostClearItemOverride,
    ClearAllItemOverrides  = HostClearAllItemOverrides,
    SetShareOverrides      = HostSetShareOverrides,

}

FC.views = FC.views or {}

function FC:GetView(db)

    local host =
        FindHost(db)

    if not host then
        return nil
    end

    local view =
        self.views[db]

    if not view then

        view = {}

        for name, method in pairs(
            VIEW_METHODS
        ) do

            view[name] = function(_, ...)
                return method(host, ...)
            end

        end

        function view:GetItemOverride(itemID)
            return host.db.Overrides[itemID]
        end

        function view:IsSharingOverrides()
            return IsSharing(host)
        end

        self.views[db] = view

    end

    return view

end

-- ----------------------------------------------------------------------------
-- Older Calls (the first host's view)
-- ----------------------------------------------------------------------------

local function FirstHost()

    return FC.hosts[1]

end

function FC:GetItemType(itemID)

    return HostGetItemType(
        FirstHost(),
        itemID
    )

end

function FC:IsTypeOverridden(itemID)

    return HostIsTypeOverridden(
        FirstHost(),
        itemID
    )

end

function FC:GetItemSubtype(itemID)

    return HostGetItemSubtype(
        FirstHost(),
        itemID
    )

end

function FC:GetItemOverride(itemID)

    return FirstHost().db.Overrides[itemID]

end

function FC:SetItemOverride(
    itemID,
    typeID
)

    HostSetItemOverride(
        FirstHost(),
        itemID,
        typeID
    )

end

function FC:ClearItemOverride(itemID)

    return HostClearItemOverride(
        FirstHost(),
        itemID
    )

end

function FC:ClearAllItemOverrides()

    return HostClearAllItemOverrides(
        FirstHost()
    )

end

-- ============================================================================
-- Item Uses (MINOR 5)
-- ============================================================================
--
-- From FC.ItemUses (ItemUses.lua, generated from the game's recipe tables).
-- Only trade goods and reagents are listed, plus bandages used as an
-- ingredient; anything else answers nil.
--
-- ============================================================================

local TIER_CODES = {

    B = FC.TIER.BASE,
    F = FC.TIER.REFINED,
    R = FC.TIER.REAGENT,

}

-- A TIER ID, or nil.

function FC:GetItemTier(itemID)

    local entry =
        self.ItemUses and
        itemID and
        self.ItemUses[itemID]

    return entry and TIER_CODES[entry[1]]

end

-- { [profession key] = recipe count, ... }, or nil. Read only: do not
-- change the table it returns.

function FC:GetItemUses(itemID)

    local entry =
        self.ItemUses and
        itemID and
        self.ItemUses[itemID]

    return entry and entry[2]

end

-- The profession with at least FC.MAIN_USER_SHARE of the item's recipes,
-- and that share; nil when no profession has that much (or no uses).

function FC:GetItemMainProfession(itemID)

    local uses =
        self:GetItemUses(itemID)

    if not uses then
        return nil
    end

    local total = 0
    local best, bestCount = nil, 0

    for profession, count in pairs(
        uses
    ) do

        total = total + count

        if count > bestCount or
           (count == bestCount and best and profession < best) then

            best      = profession
            bestCount = count

        end

    end

    if total == 0 then
        return nil
    end

    local share =
        bestCount / total

    if share < FC.MAIN_USER_SHARE then
        return nil
    end

    return best, share

end
