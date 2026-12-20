-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Friends.makeFilterButtons
-- Decompile time: 0.74 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local filterStates = require(FriendsLanding.Friends.filterStates)

return function(a1, a2) -- Line: 4; upvalues: filterStates (val)
    return {
        {text = a1.all, id = filterStates.All},
        {text = a1.online, id = filterStates.Online},
        {text = a1.inExperience, id = filterStates.InExperience},
    }
end