-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.FriendsReducer
-- Decompile time: 2.22 ms

local byUserId = require(script.Parent.Friends.byUserId)
local countsByUserId = require(script.Parent.Friends.countsByUserId)
local requests = require(script.Parent.Friends.requests)
local recommendations = require(script.Parent.Friends.recommendations)
local followings = require(script.Parent.Friends.followings)
local friendshipStatus = require(script.Parent.Friends.friendshipStatus)
local friendsRankByUserId = require(script.Parent.Friends.friendsRankByUserId)
local contactNamesByUserId = require(script.Parent.Friends.contactNamesByUserId)
local u48 = {
    countsByUserId = {},
    byUserId = {},
    requests = {receivedCount = 0, newFriendRequestsCount = 0},
    recommendations = {},
    followings = {},
    friendshipStatus = {},
    friendsRankByUserId = {},
    contactNamesByUserId = {},
}

return function(a1)
    -- Line: 24
    -- upvalues: byUserId (val), countsByUserId (val), requests (val), recommendations (val), followings (val)
    -- upvalues: friendshipStatus (val), friendsRankByUserId (val), contactNamesByUserId (val), u48 (val)
    local u3 = byUserId(a1)
    local u6 = countsByUserId(a1)
    local u9 = requests(a1)
    local u12 = recommendations(a1)
    local u15 = followings(a1)
    local u18 = friendshipStatus(a1)
    local u21 = friendsRankByUserId(a1)
    local u24 = contactNamesByUserId(a1)

    return function(a1, a2)
        -- Line: 34
        -- upvalues: u48 (upval), u3 (val), u6 (val), u9 (val), u12 (val), u15 (val), u18 (val), u21 (val), u24 (val)
        local v1 = a1 or u48
        return {
            byUserId = u3(v1.byUserId, a2),
            countsByUserId = u6(v1.countsByUserId, a2),
            requests = u9(v1.requests, a2),
            recommendations = u12(v1.recommendations, a2),
            followings = u15(v1.followings, a2),
            friendshipStatus = u18(v1.friendshipStatus, a2),
            friendsRankByUserId = u21(v1.friendsRankByUserId, a2),
            contactNamesByUserId = u24(v1.contactNamesByUserId, a2),
        }
    end
end