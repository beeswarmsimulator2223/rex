-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Utils.catalogOffersBannerAppStorage
-- Decompile time: 7.06 ms

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local SafeAppStorageService = require(Parent.AvatarExperienceCommon).Lib.SafeAppStorageService
local FFlagAXCatalogOffersDismissedStorageKeyFix = (require(Parent.AvatarExperienceFlags)).FFlagAXCatalogOffersDismissedStorageKeyFix

require(AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.MarketplaceOffersBannerTypes)

local marketplaceOffersBannerDisplay = require(AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.marketplaceOffersBannerDisplay)
local getLocalUserId = require(script.Parent.getLocalUserId)
local getMarketplaceOffersBannerOfferDisplayId = marketplaceOffersBannerDisplay.getMarketplaceOffersBannerOfferDisplayId
local getMarketplaceOffersBannerOfferDisplayTitle = marketplaceOffersBannerDisplay.getMarketplaceOffersBannerOfferDisplayTitle
local u43 = if not FFlagAXCatalogOffersDismissedStorageKeyFix then
    "AXCatalogOffersBannerDismissed"
else
    "AXCatalogOffersDismissed"
local u49 = game:DefineFastFlag("AXCatalogOffersBannerAppStorageUseMemStorage", false)

local function coerceDecodedToOfferIdMapStorage(a1) -- Line: 61
    local v1

    if typeof(a1) ~= "table" then
        return nil
    end

    local v2 = {}
    local v3 = false
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        if typeof(i) == "string" and typeof(j) == "table" then
            v1 = {}

            for k, n in j do
                if typeof(k) == "string" and n == true then
                    v1[k] = true
                end
            end

            v2[i] = v1
            v3 = true
        end
    end

    if not v3 then
        return nil
    end

    return v2
end

local function readStorageRecord(a1, a2)
    -- Line: 85
    -- upvalues: SafeAppStorageService (val), u49 (val), HttpService (val)
    -- types: a1: string, a2: function
    local u6 = SafeAppStorageService.getItem(a1, u49)

    if u6 and u6 ~= "" then
        local success, err = pcall(function() -- Line: 90; upvalues: HttpService (upval), u6 (val)
            return HttpService:JSONDecode(u6)
        end)

        if not success then
            return nil
        end

        return a2(err)
    end

    return nil
end

local function resolveVisibleOffer(a1)
    -- Line: 118
    -- upvalues: getLocalUserId (val), Players (val), readStorageRecord (val), u43 (val)
    -- upvalues: coerceDecodedToOfferIdMapStorage (val), getMarketplaceOffersBannerOfferDisplayTitle (val)
    -- upvalues: getMarketplaceOffersBannerOfferDisplayId (val)
    local v1, v2
    local v3 = getLocalUserId(Players)
    local v4 = {}

    if v3 ~= nil then
        local v5 = readStorageRecord(u43, coerceDecodedToOfferIdMapStorage)

        if v5 and v5[v3] then
            v4 = v5[v3]
        end
    end

    local v6 = nil
    local v7 = nil

    for i, j in a1.offers, v6, v7 do
        v2 = getMarketplaceOffersBannerOfferDisplayTitle(j)

        if v2 and v2 ~= "" then
            v1 = getMarketplaceOffersBannerOfferDisplayId(j)

            if v3 ~= nil then
                v1 = v4[v1 or ""] == true

                if v1 then
                    continue
                end
            end

            return j
        end
    end

    return nil
end

return {
    SHEET_FTUX_STORAGE_KEY = "AXCatalogOffersSheetFTUX",
    STORAGE_KEY = u43,
    readDismissStorage = function() -- Line: 99; upvalues: readStorageRecord (val), u43 (val), coerceDecodedToOfferIdMapStorage (val)
        return readStorageRecord(u43, coerceDecodedToOfferIdMapStorage)
    end,
    readSheetFtuxStorage = function() -- Line: 103; upvalues: readStorageRecord (val), coerceDecodedToOfferIdMapStorage (val)
        return readStorageRecord("AXCatalogOffersSheetFTUX", coerceDecodedToOfferIdMapStorage)
    end,
    dismissRecordMatchesPayload = function(a1, a2) -- Line: 107; types: a1: table, a2: table
        local v1 = a2.offerId or ""
        local v2 = false

        if a1[a2.userId] ~= nil then
            v2 = a1[a2.userId][v1] == true
        end

        return v2
    end,
    dismissedOfferIdsContains = function(a1, a2) -- Line: 57; types: a1: table, a2: string
        return a1[a2] == true
    end,
    normalizeOfferIdForStorage = function(a1) -- Line: 53; types: a1: string?
        return a1 or ""
    end,
    resolveVisibleOffer = resolveVisibleOffer,
    shouldHydrateDismissed = function(a1) -- Line: 142; upvalues: getLocalUserId (val), Players (val), resolveVisibleOffer (val)
        if getLocalUserId(Players) == nil then
            return false
        end

        return resolveVisibleOffer(a1) == nil
    end,
    shouldAutoOpenOfferSheetForCurrentOffer = function(a1)
        -- Line: 169
        -- upvalues: getLocalUserId (val), Players (val), readStorageRecord (val)
        -- upvalues: coerceDecodedToOfferIdMapStorage (val)
        -- types: a1: string?
        local v1 = getLocalUserId(Players)

        if v1 == nil then
            return false
        end

        local v2 = readStorageRecord("AXCatalogOffersSheetFTUX", coerceDecodedToOfferIdMapStorage)

        if v2 ~= nil and v2[v1] ~= nil then
            return not (v2[v1][a1 or ""] == true)
        end

        return true
    end,
    writeDismissedForCurrentOffer = function(a1)
        -- Line: 149
        -- upvalues: getLocalUserId (val), Players (val), readStorageRecord (val), u43 (val)
        -- upvalues: coerceDecodedToOfferIdMapStorage (val), HttpService (val), SafeAppStorageService (val), u49 (val)
        -- types: a1: string?
        local v1 = getLocalUserId(Players)

        if v1 == nil then
            return
        end

        local u9 = readStorageRecord(u43, coerceDecodedToOfferIdMapStorage)

        if not u9 then
            u9 = {}
        end

        local v2 = u9[v1]

        if v2 == nil then
            u9[v1] = {}
        end

        v2[a1 or ""] = true
        pcall(function()
            -- Line: 162
            -- upvalues: HttpService (upval), u9 (val), SafeAppStorageService (upval), u43 (upval), u49 (upval)
            local v1 = HttpService:JSONEncode(u9)
            SafeAppStorageService.setItem(u43, v1, u49)
            SafeAppStorageService.flush()
        end)
    end,
    writeSeenOfferSheetForCurrentOffer = function(a1)
        -- Line: 181
        -- upvalues: getLocalUserId (val), Players (val), readStorageRecord (val)
        -- upvalues: coerceDecodedToOfferIdMapStorage (val), HttpService (val), SafeAppStorageService (val), u49 (val)
        -- types: a1: string?
        local v1 = getLocalUserId(Players)

        if v1 == nil then
            return
        end

        local u9 = readStorageRecord("AXCatalogOffersSheetFTUX", coerceDecodedToOfferIdMapStorage)

        if not u9 then
            u9 = {}
        end

        local v2 = u9[v1]

        if v2 == nil then
            u9[v1] = {}
        end

        v2[a1 or ""] = true
        pcall(function()
            -- Line: 194
            -- upvalues: HttpService (upval), u9 (val), SafeAppStorageService (upval), u49 (upval)
            local v1 = HttpService:JSONEncode(u9)
            SafeAppStorageService.setItem("AXCatalogOffersSheetFTUX", v1, u49)
            SafeAppStorageService.flush()
        end)
    end,
}