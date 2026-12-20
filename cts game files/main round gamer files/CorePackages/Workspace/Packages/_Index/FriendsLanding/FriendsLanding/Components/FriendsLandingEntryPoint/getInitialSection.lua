-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingEntryPoint.getInitialSection
-- Decompile time: 0.58 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local filterStates = require(FriendsLanding.Friends.filterStates)
local pageSections = require(FriendsLanding.Friends.pageSections)
local u13 = {}
u13.candidates = {section = pageSections.TrustedFriendCandidates, filter = filterStates.Trusted}

return function(a1, a2) -- Line: 11; upvalues: u13 (val); types: a1: string?, a2: string
    if a1 == nil then
        return nil
    end

    local v1 = u13[string.lower(a1)]

    if v1 ~= nil and v1.filter == a2 then
        return v1.section
    end

    return nil
end