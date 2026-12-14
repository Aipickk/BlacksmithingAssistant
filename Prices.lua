local _, ns = ...
local L = ns.L

----------------------------------------------------------------------
-- Auction house prices of the materials
--
-- An addon can't read prices on the Internet, so this uses what the
-- game shows on the player's realm and faction:
--   * the prices Gold Rush has recorded, when it is installed (full
--     auction house scans and searches);
--   * every auction house search the player makes (this addon);
--   * Auctionator or TradeSkillMaster when they are installed.
-- The most recent price wins. Materials sold by a merchant of the
-- player's faction are left out: the merchant price is fixed.
----------------------------------------------------------------------

local FRESH = 3 * 86400 -- older prices are still shown, with their age

local function RealmKey()
    local realm = GetRealmName and GetRealmName() or ""
    local faction = UnitFactionGroup and UnitFactionGroup("player") or ""
    return realm .. "|" .. faction
end

local function Book()
    ns.db.prices = ns.db.prices or {}
    local key = RealmKey()
    ns.db.prices[key] = ns.db.prices[key] or {}
    return ns.db.prices[key]
end

-- Materials used by the route, its parts or the recipes (built once).
local materials
function ns.IsMaterial(itemID)
    if not materials then
        materials = {}
        local function add(list)
            for _, mat in ipairs(list or {}) do
                materials[mat[1]] = true
            end
        end
        for _, step in ipairs(ns.STEPS or {}) do
            add(step.mats)
        end
        for _, part in ipairs(ns.PARTS or {}) do
            if part.item then
                materials[part.item] = true
            end
            add(part.mats)
        end
        for _, recipe in ipairs(ns.RECIPES or {}) do
            add(recipe.mats)
        end
    end
    return materials[itemID] or false
end

local function Record(itemID, unitPrice)
    if type(itemID) ~= "number" or type(unitPrice) ~= "number" or unitPrice <= 0 then
        return
    end
    if not ns.IsMaterial(itemID) then
        return -- only the materials this addon shows
    end
    Book()[itemID] = { p = math.floor(unitPrice), t = time() }
    ns.QueueRefresh()
end

-- Prices recorded by Gold Rush (same realm and faction).
local function GoldRushPrice(itemID)
    local db = GoldRushDB
    local book = type(db) == "table" and type(db.prices) == "table" and db.prices[RealmKey()]
    local e = type(book) == "table" and book[itemID]
    if type(e) == "table" and type(e.p) == "number" and e.p > 0 then
        return e.p, e.t
    end
end

local function OtherAddonPrice(itemID)
    if Auctionator and Auctionator.API and Auctionator.API.v1 and Auctionator.API.v1.GetAuctionPriceByItemID then
        local ok, price = pcall(Auctionator.API.v1.GetAuctionPriceByItemID, "Blacksmithing Assistant", itemID)
        if ok and type(price) == "number" and price > 0 then
            return price, "Auctionator"
        end
    end
    if TSM_API and TSM_API.GetCustomPriceValue then
        local ok, price = pcall(TSM_API.GetCustomPriceValue, "dbminbuyout", "i:" .. itemID)
        if ok and type(price) == "number" and price > 0 then
            return price, "TSM"
        end
    end
end

-- Trade goods sold by merchants everywhere (threads, dyes, salt, flux,
-- vials, spices, seeds, rods...): their price is fixed, no need for the
-- auction house. Same list in every Aipickk profession addon.
local MERCHANT_GOODS = {
    [159] = true, [2320] = true, [2321] = true, [2324] = true, [2325] = true,
    [2604] = true, [2605] = true, [2678] = true, [2692] = true, [2880] = true,
    [3371] = true, [3372] = true, [3466] = true, [3713] = true, [4289] = true,
    [4291] = true, [4340] = true, [4341] = true, [4342] = true, [4470] = true,
    [4605] = true, [6217] = true, [6260] = true, [6261] = true, [8343] = true,
    [8925] = true, [10290] = true, [11291] = true, [14341] = true, [17034] = true,
    [17035] = true, [18256] = true, [18567] = true,
}
local MERCHANT_NOTES = {
    TRADE_SUPPLIER = true, POTION_VENDOR = true, REAGENT_VENDOR = true,
    GENERAL_SUPPLIER = true, FOOD_VENDOR = true, ENCH_VENDOR = true,
}

-- True when a merchant of the player's faction sells the material.
function ns.SoldByMerchant(itemID)
    if MERCHANT_GOODS[itemID] then
        return true
    end
    local src = ns.SOURCES and ns.SOURCES[itemID]
    if not src then
        return false
    end
    if src.note and MERCHANT_NOTES[src.note] then
        return true
    end
    return src.vendors and ns.VendorText(src.vendors, 1) ~= "" or false
end

-- Pages call this after setting a text (the Theme may draw it again).
if not ns.RedrawText then
    function ns.RedrawText() end
end

-- Lowest auction price of one unit: price, source, time (or nil).
function ns.AuctionPrice(itemID)
    if ns.db.showPrices == false or ns.SoldByMerchant(itemID) then
        return nil
    end
    local best, source, stamp
    local own = Book()[itemID]
    if own then
        best, source, stamp = own.p, "search", own.t
    end
    local gr, grTime = GoldRushPrice(itemID)
    if gr and (not stamp or (grTime or 0) > stamp) then
        best, source, stamp = gr, "goldrush", grTime
    end
    if not best or (stamp and time() - stamp > FRESH) then
        local other, otherSource = OtherAddonPrice(itemID)
        if other then
            return other, otherSource, nil
        end
    end
    return best, source, stamp
end

-- Cost of the missing units of a list of { itemID, need } entries:
-- total in copper, how many materials have a price, how many don't.
function ns.MissingCost(entries)
    local total, priced, unknown = 0, 0, 0
    for _, e in ipairs(entries) do
        local itemID, need, kind = e[1], e[2], e[3]
        if kind ~= "craft" then
            local missing = need - ns.GetItemCount(itemID)
            if missing > 0 and not ns.SoldByMerchant(itemID) then
                local price = ns.AuctionPrice(itemID)
                if price then
                    total = total + price * missing
                    priced = priced + 1
                else
                    unknown = unknown + 1
                end
            end
        end
    end
    return total, priced, unknown
end

-- Money as text: gold and silver (copper only under one gold).
function ns.Money(copper)
    copper = math.floor(copper + 0.5)
    if copper >= 10000 then
        copper = copper - copper % 100
    end
    if GetCoinTextureString then
        local ok, text = pcall(GetCoinTextureString, copper)
        if ok and text then
            return text
        end
    end
    local g, s, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
    local parts = {}
    if g > 0 then parts[#parts + 1] = g .. L["GOLD_ABBR"] end
    if s > 0 then parts[#parts + 1] = s .. L["SILVER_ABBR"] end
    if c > 0 or #parts == 0 then parts[#parts + 1] = c .. L["COPPER_ABBR"] end
    return table.concat(parts, " ")
end

local function AgeText(stamp)
    local age = time() - stamp
    if age < 3600 then
        return string.format(L["AGE_MIN"], math.max(1, math.floor(age / 60)))
    elseif age < 86400 then
        return string.format(L["AGE_HOURS"], math.floor(age / 3600))
    end
    return string.format(L["AGE_DAYS"], math.floor(age / 86400))
end

-- Lines added to a material's tooltip.
function ns.PriceTooltip(tooltip, itemID)
    if ns.db.showPrices == false then
        return
    end
    if ns.SoldByMerchant(itemID) then
        tooltip:AddLine(L["PRICE_MERCHANT"], 0.62, 0.68, 0.72, true)
        return
    end
    local price, source, stamp = ns.AuctionPrice(itemID)
    if not price then
        tooltip:AddLine(L["PRICE_UNKNOWN"], 0.62, 0.68, 0.72, true)
        return
    end
    local from = L["PRICE_FROM_" .. string.upper(source)] or source
    if stamp then
        from = from .. ", " .. AgeText(stamp)
    end
    tooltip:AddLine(string.format(L["PRICE_LINE"], ns.Money(price), from), 1, 0.82, 0, true)
    if stamp and time() - stamp > FRESH then
        tooltip:AddLine(L["PRICE_OLD"], 0.62, 0.68, 0.72, true)
    end
end

----------------------------------------------------------------------
-- Prices seen while the player searches the auction house
----------------------------------------------------------------------

local function RecordBrowse()
    if not (C_AuctionHouse and C_AuctionHouse.GetBrowseResults) then
        return
    end
    local ok, results = pcall(C_AuctionHouse.GetBrowseResults)
    if not ok or type(results) ~= "table" then
        return
    end
    for _, r in ipairs(results) do
        local key = r.itemKey
        if key and key.itemID and r.minPrice and r.minPrice > 0 then
            Record(key.itemID, r.minPrice)
        end
    end
end

local function RecordCommodity(itemID)
    if not (itemID and C_AuctionHouse and C_AuctionHouse.GetCommoditySearchResultInfo) then
        return
    end
    local ok, first = pcall(C_AuctionHouse.GetCommoditySearchResultInfo, itemID, 1)
    if ok and type(first) == "table" and first.unitPrice then
        Record(itemID, first.unitPrice)
    end
end

local function RecordItemSearch(itemKey)
    if not (type(itemKey) == "table" and itemKey.itemID and C_AuctionHouse and C_AuctionHouse.GetItemSearchResultInfo) then
        return
    end
    local ok, first = pcall(C_AuctionHouse.GetItemSearchResultInfo, itemKey, 1)
    if ok and type(first) == "table" and first.buyoutAmount and first.buyoutAmount > 0 then
        Record(itemKey.itemID, first.buyoutAmount / math.max(1, first.quantity or 1))
    end
end

local frame = CreateFrame("Frame")
for _, event in ipairs({ "AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", "AUCTION_HOUSE_BROWSE_RESULTS_ADDED",
    "COMMODITY_SEARCH_RESULTS_UPDATED", "ITEM_SEARCH_RESULTS_UPDATED", "AUCTION_HOUSE_CLOSED" }) do
    pcall(frame.RegisterEvent, frame, event)
end
frame:SetScript("OnEvent", function(_, event, arg1)
    if not ns.db then
        return
    end
    if event == "AUCTION_HOUSE_BROWSE_RESULTS_UPDATED" or event == "AUCTION_HOUSE_BROWSE_RESULTS_ADDED" then
        RecordBrowse()
    elseif event == "COMMODITY_SEARCH_RESULTS_UPDATED" then
        RecordCommodity(arg1)
    elseif event == "ITEM_SEARCH_RESULTS_UPDATED" then
        RecordItemSearch(arg1)
    elseif event == "AUCTION_HOUSE_CLOSED" then
        ns.QueueRefresh() -- Gold Rush may have scanned meanwhile
    end
end)
