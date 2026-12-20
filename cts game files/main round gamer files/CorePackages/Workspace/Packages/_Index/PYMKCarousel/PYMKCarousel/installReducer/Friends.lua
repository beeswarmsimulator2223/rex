-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.installReducer.Friends
-- Decompile time: 1.00 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local dependencies = require(PYMKCarousel.dependencies)
local RoduxFriends = dependencies.RoduxFriends
local convertActions = dependencies.convertActions
local friendsActionAdaptor = dependencies.friendsActionAdaptor
local llama = dependencies.llama
local friendsOmniActionAdaptor = require(script.Parent.friendsOmniActionAdaptor)
local u17 = {
    countsByUserId = {},
    byUserId = {},
    requests = {
        receivedCount = 0,
        newFriendRequestsCount = 0,
        byUserId = {},
        mutualFriends = {},
        sentAt = {},
        sourceUniverseIds = {},
    },
    recommendations = {byUserId = {}, bySource = {}},
    friendshipStatus = {},
    friendsRankByUserId = {},
}
local u31 = RoduxFriends.installReducer()

local function v1(a1)
    -- Line: 30
    -- upvalues: llama (val), friendsActionAdaptor (val), RoduxFriends (val), friendsOmniActionAdaptor (val)
    return llama.Dictionary.join(friendsActionAdaptor(RoduxFriends), friendsOmniActionAdaptor(a1))
end

return function(a1)
    -- Line: 34
    -- upvalues: convertActions (val), u31 (val), llama (val), friendsActionAdaptor (val), RoduxFriends (val)
    -- upvalues: friendsOmniActionAdaptor (val), u17 (val)
    return convertActions(u31, llama.Dictionary.join(friendsActionAdaptor(RoduxFriends), friendsOmniActionAdaptor(a1)), u17)
end