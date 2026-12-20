-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceOffers.InExperienceOffers.Utils.hasOfferForAnyKey
-- Decompile time: 0.85 ms

local InExperienceOffers = script:FindFirstAncestor("InExperienceOffers")
local getOffersForKey = require(InExperienceOffers.Utils.getOffersForKey)

require(InExperienceOffers.Types)

return function(a1, a2) -- Line: 12; upvalues: getOffersForKey (val); types: a2: table
    for i, j in a2 do
        if getOffersForKey(a1, j) ~= nil then
            return true
        end
    end

    return false
end