-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.requests
-- Decompile time: 2.31 ms

local Parent = (script:FindFirstAncestor("FriendsRodux")).Parent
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
local isUnseen = require(script.isUnseen)
local newFriendRequestsCount = require(script.newFriendRequestsCount)

return function(a1)
    -- Line: 17
    -- upvalues: Rodux (val), receivedCount (val), byUserId (val), mutualFriends (val), sourceUniverseIds (val)
    -- upvalues: nextPageCursor (val), sentAt (val), originSourceType (val), order (val), senderNickname (val)
    -- upvalues: isUnseen (val), newFriendRequestsCount (val)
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
        isUnseen = isUnseen(a1),
        newFriendRequestsCount = newFriendRequestsCount(a1),
    })
end