-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Reducers.Friends.recommendations
-- Decompile time: 0.62 ms

local Parent = (script:FindFirstAncestor("RoduxFriends")).Parent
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