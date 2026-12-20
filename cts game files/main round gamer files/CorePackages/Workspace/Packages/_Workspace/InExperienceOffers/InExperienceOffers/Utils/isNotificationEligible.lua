-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Utils.isNotificationEligible
-- Decompile time: 0.97 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
require(InExperienceOffers.Types)

local isOfferExpired = require(InExperienceOffers.Utils.isOfferExpired)
local u17 = game:DefineFastInt("InExperienceOffersNotificationMaxExposureCount", 3)
local u23 = game:DefineFastInt("InExperienceOffersNotificationCooldownSeconds", 86400)

return function(a1, a2) -- Line: 22; upvalues: isOfferExpired (val), u17 (val), u23 (val)
    if a1.offerStatus ~= "AVAILABLE" or isOfferExpired(a1) then
        return false
    end

    local v1 = a2[a1.offerId]

    if v1 == nil then
        return true
    end

    if u17 <= v1.exposureCount then
        return false
    end

    local v2 = DateTime.fromIsoDate(v1.lastExposureUTCTime)

    if v2 == nil then
        return false
    end

    return u23 <= DateTime.now().UnixTimestamp - v2.UnixTimestamp
end