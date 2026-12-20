-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Utils.toSubjectPresence
-- Decompile time: 0.58 ms

local SocialCommon = script:FindFirstAncestor("SocialCommon")
require(SocialCommon.Enums.PresenceTypes)

return function(a1) -- Line: 23; types: a1: table
    return {
        locationString = a1.lastLocation,
        locationPlaceId = a1.placeId,
        locationRootPlaceId = a1.rootPlaceId,
        locationUniverseId = a1.universeId,
        status = a1.userPresenceType,
    }
end