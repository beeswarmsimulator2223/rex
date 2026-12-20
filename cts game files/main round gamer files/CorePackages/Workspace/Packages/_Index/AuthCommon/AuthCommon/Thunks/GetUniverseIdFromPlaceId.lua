-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.GetUniverseIdFromPlaceId
-- Decompile time: 1.25 ms

local Parent = (script:FindFirstAncestor("AuthCommon")).Parent
local Url = require(Parent.Http).Url

return function(a1, a2) -- Line: 5; upvalues: Url (val)
    return (a1(string.format("%suniverses/v1/places/%d/universe", Url.APIS_URL, a2), "GET")):andThen(function(a1)
        -- Line: 8
        -- upvalues: a2 (val)
        if a1 and a1.responseBody and a1.responseBody.universeId then
            return a1.responseBody.universeId
        end

        error("Failed to get universeId from placeId: " .. tostring(a2))
    end)
end