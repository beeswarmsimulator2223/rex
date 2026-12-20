-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Reducers.FriendsReducer
-- Decompile time: 2.14 ms

local byUserId = require(script.Parent.Friends.byUserId)
local countsByUserId = require(script.Parent.Friends.countsByUserId)
local requests = require(script.Parent.Friends.requests)
local recommendations = require(script.Parent.Friends.recommendations)
local friendshipStatus = require(script.Parent.Friends.friendshipStatus)
local friendsRankByUserId = require(script.Parent.Friends.friendsRankByUserId)
local contactNamesByUserId = require(script.Parent.Friends.contactNamesByUserId)
local u42 = {
    countsByUserId = {},
    byUserId = {},
    requests = {receivedCount = 0},
    recommendations = {},
    friendshipStatus = {},
    friendsRankByUserId = {},
    contactNamesByUserId = {},
}

return function(a1)
    -- Line: 21
    -- upvalues: u42 (val), byUserId (val), countsByUserId (val), requests (val), recommendations (val)
    -- upvalues: friendshipStatus (val), friendsRankByUserId (val), contactNamesByUserId (val)
    return function(a1_2, a2)
        -- Line: 22
        -- upvalues: u42 (upval), byUserId (upval), a1 (val), countsByUserId (upval), requests (upval)
        -- upvalues: recommendations (upval), friendshipStatus (upval), friendsRankByUserId (upval)
        -- upvalues: contactNamesByUserId (upval)
        local v1 = a1_2 or u42
        local v2 = byUserId(a1)
        local v3 = countsByUserId(a1)
        local v4 = requests(a1)
        local v5 = recommendations(a1)
        local v6 = friendshipStatus(a1)
        local v7 = friendsRankByUserId(a1)
        local v8 = contactNamesByUserId(a1)

        return {
            byUserId = v2(v1.byUserId, a2),
            countsByUserId = v3(a1_2, a2),
            requests = v4(v1.requests, a2),
            recommendations = v5(v1.recommendations, a2),
            friendshipStatus = v6(v1.friendshipStatus, a2),
            friendsRankByUserId = v7(v1.friendsRankByUserId, a2),
            contactNamesByUserId = v8(v1.contactNamesByUserId, a2),
        }
    end
end