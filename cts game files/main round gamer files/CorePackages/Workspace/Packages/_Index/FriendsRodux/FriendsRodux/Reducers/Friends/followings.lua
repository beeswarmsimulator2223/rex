-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.followings
-- Decompile time: 0.50 ms

local Parent = (script:FindFirstAncestor("FriendsRodux")).Parent
local Rodux = require(Parent.Rodux)
local followingStatuses = require(script.followingStatuses)

return function(a1) -- Line: 6; upvalues: Rodux (val), followingStatuses (val)
    return Rodux.combineReducers({followingStatuses = followingStatuses(a1)})
end