-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Api.PostCartPricingForOffers.normalizeCartPricingForOffersResponse
-- Decompile time: 2.62 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local normalize = AvatarExperienceCommon.Utils.normalize
local normalizeBoolean = normalize.normalizeBoolean
local normalizeNumber = normalize.normalizeNumber
local normalizeNotEmptyString = normalize.normalizeNotEmptyString
local makeNormalizeTableFn = normalize.makeNormalizeTableFn
local makeNormalizeListFn = normalize.makeNormalizeListFn
local makeRequired = normalize.makeRequired

require(script.Parent.CartPricingForOffersTypes)

local FFlagAXUpdateOffersEndsUIWithBadge = AvatarExperienceFlags.FFlagAXUpdateOffersEndsUIWithBadge
local v1 = makeNormalizeTableFn({
    discounts = {
        fn = makeNormalizeListFn(
            (makeNormalizeTableFn({
                discountCampaign = {fn = normalizeNotEmptyString},
                localizedDiscountAttribution = {fn = normalizeNotEmptyString},
                robuxDiscountAmount = {fn = normalizeNumber},
                robuxDiscountPercentage = {fn = normalizeNumber},
            }))
        ),
    },
    originalPrice = {fn = normalizeNumber},
    totalDiscountAmount = {fn = normalizeNumber},
    totalDiscountPercentage = {fn = normalizeNumber},
})
local u51 = makeNormalizeTableFn({
    collectibleItemId = makeRequired(normalizeNotEmptyString),
    discountInformation = {fn = v1},
    priceInRobux = {fn = normalizeNumber},
    regularPriceInRobux = {fn = normalizeNumber},
})
local u68 = if not FFlagAXUpdateOffersEndsUIWithBadge then
    makeNormalizeTableFn({
        localizedDescription = {fn = normalizeNotEmptyString},
        offerId = makeRequired(normalizeNotEmptyString),
        selected = {fn = normalizeBoolean},
    })
else
    makeNormalizeTableFn({
        expirationTimeUtc = {fn = normalizeNotEmptyString},
        localizedDescription = {fn = normalizeNotEmptyString},
        offerId = makeRequired(normalizeNotEmptyString),
        selected = {fn = normalizeBoolean},
    })

return function(a1)
    -- Line: 57
    -- upvalues: makeNormalizeListFn (val), u51 (val), u68 (val), normalizeNotEmptyString (val)
    local v1, v2

    if a1 == nil then
        return nil, nil
    end

    if type(a1) ~= "table" then
        return nil, "CartPricingForOffers: unexpected response body type"
    end

    local v3 = {items = {}}
    local v4 = {}

    if a1.items ~= nil then
        v1, v2 = makeNormalizeListFn(u51)(a1.items)

        if v2 then
            table.insert(v4, (("items normalization failed with: %*"):format(v2)))
        end

        v3.items = v1
    end

    if a1.availableOffers ~= nil then
        v1, v2 = makeNormalizeListFn(u68)(a1.availableOffers)

        if v2 then
            table.insert(v4, (("availableOffers normalization failed with: %*"):format(v2)))
        end

        v3.availableOffers = v1
    end

    v3.savingsSummary = normalizeNotEmptyString(a1.savingsSummary)

    return v3, if not next(v4) then nil else table.concat(v4, " ")
end