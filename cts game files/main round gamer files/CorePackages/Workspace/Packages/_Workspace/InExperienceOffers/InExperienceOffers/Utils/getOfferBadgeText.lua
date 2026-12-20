-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Utils.getOfferBadgeText
-- Decompile time: 1.07 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local getOffersForKey = require(InExperienceOffers.Utils.getOffersForKey)
local selectActiveOffer = require(InExperienceOffers.Utils.selectActiveOffer)

require(InExperienceOffers.Types)

return function(a1, a2) -- Line: 9; upvalues: getOffersForKey (val), selectActiveOffer (val); types: a2: string?
    if a2 == nil then
        return nil
    end

    local v1 = selectActiveOffer(getOffersForKey(a1, a2), "menuBadge")

    if v1 == nil then
        return nil
    end

    local menuBadge = v1.presentationData.menuBadge

    if menuBadge ~= nil then
        return menuBadge.title
    end

    return nil
end