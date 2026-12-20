-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.TestHelpers.mockedRecommendations
-- Decompile time: 4.09 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local dependencies = require(PYMKCarousel.dependencies)
local Dash = dependencies.Dash
local RoduxFriends = dependencies.RoduxFriends
local RoduxUsers = dependencies.RoduxUsers
local SocialCommon = dependencies.SocialCommon
local Recommendation = RoduxFriends.Models.Recommendation
local RecommendationContextType = RoduxFriends.Enums.RecommendationContextType
local User = RoduxUsers.Models.User
local RecommendationSourceEnum = SocialCommon.Enums.RecommendationSourceEnum
local RECOMMENDATION_SESSION_ID_KEY = (require(PYMKCarousel.Common.Constants)).RECOMMENDATION_SESSION_ID_KEY
local PresenceType = (require(PYMKCarousel.installReducer.RoduxPresence)).Enums.PresenceType
local HomepagePYMKCarousel = RecommendationSourceEnum.HomepagePYMKCarousel
local v1 = {
    longName = "1_longName",
    noContext = "2_noContext",
    mutualContextPlural = "3_mutualContextPlural",
    mutualContextSingle = "4_mutualContextSingle",
    mutualContextNone = "5_mutualContextNone",
    frequentContext = "6_frequentContext",
    pendingFriendRequest = "7_pendingFriendRequest",
    incomingFriendRequest = "8_incomingFriendRequest",
    contact = "9_contact",
}
local v2 = Dash.map(
    Dash.values(v1),
    function(a1) -- Line: 32
        return {id = a1}
    end
)
local v3 = {
    LocalUserId = "123456",
    ScreenSize = Vector2.new(1920, 1080),
    TopBar = {topBarHeight = 10},
    GlobalGuiInset = {bottom = 10},
}
local v4 = {NetworkStatus = {}}
local v5 = {}
local v6 = {}
v6[v1.longName] = (User.mock({displayName = "Very Long Display Name"}))
v6[v1.noContext] = (User.mock())
v6[v1.mutualContextPlural] = (User.mock())
v6[v1.mutualContextSingle] = (User.mock())
v6[v1.mutualContextNone] = (User.mock())
v6[v1.frequentContext] = (User.mock())
v6[v1.pendingFriendRequest] = (User.mock())
v6[v1.incomingFriendRequest] = (User.mock())
v6[v1.contact] = (User.mock())
v5.byUserId = v6
v4.Users = v5
v5 = {}
v6 = {}
local v7 = {}
v7[HomepagePYMKCarousel] = {
    [v1.longName] = true,
    [v1.noContext] = true,
    [v1.mutualContextPlural] = true,
    [v1.mutualContextSingle] = true,
    [v1.mutualContextNone] = true,
    [v1.frequentContext] = true,
    [v1.pendingFriendRequest] = true,
    [v1.incomingFriendRequest] = true,
    [v1.contact] = true,
}
v6.bySource = v7
v7 = {}
local v8 = {}
v8[v1.longName] = (Recommendation.mock({rank = 5, id = v1.longName}))
v8[v1.noContext] = (Recommendation.mock({rank = 6, id = v1.noContext, contextType = RecommendationContextType.None}))
v8[v1.mutualContextPlural] = (Recommendation.mock({
    rank = 10,
    id = v1.mutualContextPlural,
    contextType = RecommendationContextType.MutualFriends,
    mutualFriendsList = {"111", "222", "333"},
}))
v8[v1.mutualContextSingle] = (Recommendation.mock({
    rank = 12,
    id = v1.mutualContextSingle,
    contextType = RecommendationContextType.MutualFriends,
    mutualFriendsList = {"111"},
}))
v8[v1.mutualContextNone] = (Recommendation.mock({
    rank = 1,
    id = v1.mutualContextNone,
    contextType = RecommendationContextType.MutualFriends,
    mutualFriendsList = {},
}))
v8[v1.frequentContext] = (Recommendation.mock({
    rank = 0,
    id = v1.frequentContext,
    contextType = RecommendationContextType.Frequents,
    mutualFriendsList = {},
}))
v8[v1.pendingFriendRequest] = (Recommendation.mock({rank = 70, id = v1.pendingFriendRequest}))
v8[v1.incomingFriendRequest] = (Recommendation.mock({rank = 71, id = v1.incomingFriendRequest}))
v8[v1.contact] = (Recommendation.new({
    rank = 80,
    entityId = "contact_entity_1",
    entityDisplayName = "Contact Display Name",
    id = v1.contact,
    contextType = RecommendationContextType.Contacts,
    thumbnailEntities = {avatarImageUrl = "https://example.com/contact-avatar.png", headshotImageUrl = ""},
}))
v7["123456"] = v8
v6.byUserId = v7
v6.hasIncomingFriendRequest = {[v1.incomingFriendRequest] = true}
v5.recommendations = v6
v6 = {}
v6[v1.pendingFriendRequest] = Enum.FriendStatus.FriendRequestSent
v5.friendshipStatus = v6
v4.Friends = v5
v4.Analytics = {bySessionKey = {[RECOMMENDATION_SESSION_ID_KEY] = "mockedRecommendationSessionId"}}
v5 = {}
v6 = {}
v6[v1.noContext] = {userPresenceType = PresenceType.Online}
v5.byUserId = v6
v4.Presence = v5
v3.PYMKCarousel = v4

return {recommendationIds = v1, state = v3, recommendationIdsList = v2}