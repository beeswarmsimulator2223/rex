-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Reducers.Friends.requests
-- Decompile time: 0.86 ms

local Parent = (script:FindFirstAncestor("RoduxFriends")).Parent
local Rodux = require(Parent.Rodux)
local receivedCount = require(script.receivedCount)
local byUserId = require(script.byUserId)
local mutualFriends = require(script.mutualFriends)
local sourceUniverseIds = require(script.sourceUniverseIds)
local nextPageCursor = require(script.nextPageCursor)
local sentAt = require(script.sentAt)
local originSourceType = require(script.originSourceType)
local order = require(script.order)
local senderNickname = require(script.senderNickname)

return function(a1)
    -- Line: 14
    -- upvalues: Rodux (val), receivedCount (val), byUserId (val), mutualFriends (val), sourceUniverseIds (val)
    -- upvalues: nextPageCursor (val), sentAt (val), originSourceType (val), order (val), senderNickname (val)
    return Rodux.combineReducers({
        receivedCount = receivedCount(a1),
        byUserId = byUserId(a1),
        mutualFriends = mutualFriends(a1),
        sourceUniverseIds = sourceUniverseIds(a1),
        nextPageCursor = nextPageCursor(a1),
        sentAt = sentAt(a1),
        originSourceType = originSourceType(a1),
        order = order(a1),
        senderNickname = senderNickname(a1),
    })
end