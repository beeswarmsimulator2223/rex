-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.GetMarketplaceOffersBanner.normalizeMarketplaceOffersBannerResponse
-- Decompile time: 5.27 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local normalize = AvatarExperienceCommon.Utils.normalize
local normalizeNotEmptyString = normalize.normalizeNotEmptyString
local makeNormalizeTableFn = normalize.makeNormalizeTableFn
local makeRequired = normalize.makeRequired

require(script.Parent.MarketplaceOffersBannerTypes)

local decodeLuauUnicodeEscapes = require(script.Parent.decodeLuauUnicodeEscapes)
local FFlagAXUpdateOffersEndsUIWithBadge = AvatarExperienceFlags.FFlagAXUpdateOffersEndsUIWithBadge

local function normalizeDisplayString(a1)
    -- Line: 21
    -- upvalues: normalizeNotEmptyString (val), decodeLuauUnicodeEscapes (val)
    local v1, v2 = normalizeNotEmptyString(a1)

    if v1 == nil then
        return nil, v2
    end

    return (decodeLuauUnicodeEscapes(v1)), nil
end

local u37 = makeNormalizeTableFn({
    modalTitle = makeRequired(normalizeDisplayString),
    offerBodyLinkText = makeRequired(normalizeDisplayString),
    modalHeroIcon = normalizeNotEmptyString,
    termsBody = normalizeDisplayString,
    termsModalTitle = normalizeDisplayString,
})

local function normalizeModalForOfferRow(a1)
    -- Line: 81
    -- upvalues: normalizeNotEmptyString (val), u37 (val)
    -- types: a1: table
    local modal_2 = nil

    if type(a1.modal) == "table" then
        modal_2 = a1.modal
    elseif normalizeNotEmptyString(a1.modalTitle) ~= nil then
        modal_2 = a1
    end

    if not modal_2 then
        return nil
    end

    local v1 = u37(modal_2)

    if v1 and v1.modalTitle and v1.offerBodyLinkText then
        return v1
    end

    return nil
end

local function normalizeOfferRow(a1)
    -- Line: 100
    -- upvalues: normalizeNotEmptyString (val), decodeLuauUnicodeEscapes (val), FFlagAXUpdateOffersEndsUIWithBadge (val)
    -- upvalues: u37 (val)
    local v1

    if type(a1) ~= "table" then
        return nil, (("expected offer row to be a table, got %*"):format((type(a1))))
    end

    local v2 = normalizeNotEmptyString(a1.icon)
    local v3 = normalizeNotEmptyString(a1.localizedText)
    local v4 = if v3 ~= nil then decodeLuauUnicodeEscapes(v3) else nil
    local v5 = normalizeNotEmptyString(a1.offerId)
    v3 = if not FFlagAXUpdateOffersEndsUIWithBadge then
        nil
    else
        normalizeNotEmptyString(a1.expirationTimeInUTC)

    if not v2 and not v4 and not v5 then
        return nil, "offer row has no recognized identity fields (icon, localizedText, offerId)"
    end

    local v6 = {}

    if v2 then
        v6.icon = v2
    end

    if v4 then
        v6.localizedText = v4
    end

    if v5 then
        v6.offerId = v5
    end

    if FFlagAXUpdateOffersEndsUIWithBadge and v3 then
        v6.expirationTimeInUTC = v3
    end

    local modal_2 = nil

    if type(a1.modal) == "table" then
        modal_2 = a1.modal
    elseif normalizeNotEmptyString(a1.modalTitle) ~= nil then
        modal_2 = a1
    end

    if modal_2 then
        local v7 = u37(modal_2)
        v1 = if not v7 then
            nil
        else
            if not v7.modalTitle then nil else if v7.offerBodyLinkText then v7 else nil
    else
        v1 = nil
    end

    v6.modal = v1

    return v6, nil
end

return function(a1) -- Line: 133; upvalues: normalizeOfferRow (val)
    local v1, v2

    if a1 == nil then
        return nil, nil
    end

    if type(a1) ~= "table" then
        return nil, (("MarketplaceOffersBanner: expected response body to be a table, got %*"):format((type(a1))))
    end

    local offers = a1.offers

    if offers == nil then
        return nil, nil
    end

    if type(offers) ~= "table" then
        return nil,
            (("MarketplaceOffersBanner: expected 'offers' field to be a table, got %*"):format((type(offers))))
    end

    if #offers == 0 then
        return nil, nil
    end

    local v3 = {}
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in offers, v5, v6 do
        v2, v1 = normalizeOfferRow(j)

        if v1 then
            table.insert(v3, (("offers[%*]: %*"):format(i, v1)))
        end

        if v2 then
            table.insert(v4, v2)
        end
    end

    local v7 = nil

    if next(v3) then
        v7 = "MarketplaceOffersBanner: " .. table.concat(v3, "; ")
    end

    if #v4 == 0 then
        return nil, v7
    end

    return {offers = v4}, v7
end