-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Presence.isPresenceInBuild
-- Decompile time: 1.02 ms

local LocationType = require(script.Parent.Enums.LocationType)
local PresenceType = require(script.Parent.Enums.PresenceType)

require(script.Parent.normalizePresenceRawData)

return function(a1) -- Line: 7; upvalues: PresenceType (val), LocationType (val)
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.userPresenceType == PresenceType.Online then
            v1 = a1.locationType == LocationType.Build
        end
    end

    return v1
end