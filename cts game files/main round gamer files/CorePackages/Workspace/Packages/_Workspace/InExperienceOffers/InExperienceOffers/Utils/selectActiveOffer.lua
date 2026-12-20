-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Utils.selectActiveOffer
-- Decompile time: 1.04 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local isOfferExpired = require(InExperienceOffers.Utils.isOfferExpired)

require(InExperienceOffers.Types)

return function(a1, a2) -- Line: 34; upvalues: isOfferExpired (val); types: a1: table?, a2: string
    local presentationData

    if a1 == nil then
        return nil
    end

    for i, j in a1 do
        presentationData = j.presentationData

        if j.offerStatus == "AVAILABLE"
            and presentationData ~= nil
            and presentationData[a2] ~= nil
            and not isOfferExpired(j) then
            return {
                offerId = j.offerId,
                offerStatus = j.offerStatus,
                featureKeys = j.featureKeys,
                expirationTimeInUTC = j.expirationTimeInUTC,
                presentationData = presentationData,
            }
        end
    end

    return nil
end