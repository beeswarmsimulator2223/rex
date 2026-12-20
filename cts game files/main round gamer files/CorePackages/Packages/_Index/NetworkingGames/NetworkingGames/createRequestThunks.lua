-- Script path: game:GetService("CorePackages").Packages._Index.NetworkingGames.NetworkingGames.createRequestThunks
-- Decompile time: 0.77 ms

local networkRequests = script.Parent.networkRequests
local createGetExperiencesPlayabilityStatus = require(networkRequests.createGetExperiencesPlayabilityStatus)
local createGetExperiencesProductInfo = require(networkRequests.createGetExperiencesProductInfo)
local createGetExperiencesDetails = require(networkRequests.createGetExperiencesDetails)
local createGetExperienceMedia = require(networkRequests.createGetExperienceMedia)

return function(a1)
    -- Line: 8
    -- upvalues: createGetExperiencesPlayabilityStatus (val), createGetExperiencesProductInfo (val)
    -- upvalues: createGetExperiencesDetails (val), createGetExperienceMedia (val)
    return {
        GetExperiencesPlayabilityStatus = createGetExperiencesPlayabilityStatus(a1),
        GetExperiencesProductInfo = createGetExperiencesProductInfo(a1),
        GetExperiencesDetails = createGetExperiencesDetails(a1),
        GetExperienceMedia = createGetExperienceMedia(a1),
    }
end