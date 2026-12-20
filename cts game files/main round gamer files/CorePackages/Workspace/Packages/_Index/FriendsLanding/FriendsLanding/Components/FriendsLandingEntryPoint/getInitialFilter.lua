-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingEntryPoint.getInitialFilter
-- Decompile time: 0.97 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local filterStates = require(FriendsLanding.Friends.filterStates)
local u9 = {
    all = filterStates.All,
    online = filterStates.Online,
    trusted = filterStates.Trusted,
}

return function(a1) -- Line: 12; upvalues: filterStates (val), u9 (val); types: a1: string?
    if a1 == nil then
        return filterStates.All
    end

    return u9[string.lower(a1)] or filterStates.All
end