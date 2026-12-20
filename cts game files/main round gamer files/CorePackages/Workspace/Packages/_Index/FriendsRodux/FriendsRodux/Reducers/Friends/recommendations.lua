-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.recommendations
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("FriendsRodux")).Parent
local Rodux = require(Parent.Rodux)
local byUserId = require(script.byUserId)
local bySource = require(script.bySource)
local hasIncomingFriendRequest = require(script.hasIncomingFriendRequest)

return function(a1) -- Line: 8; upvalues: Rodux (val), byUserId (val), bySource (val), hasIncomingFriendRequest (val)
    return Rodux.combineReducers({
        byUserId = byUserId(a1),
        bySource = bySource(a1),
        hasIncomingFriendRequest = hasIncomingFriendRequest(a1),
    })
end