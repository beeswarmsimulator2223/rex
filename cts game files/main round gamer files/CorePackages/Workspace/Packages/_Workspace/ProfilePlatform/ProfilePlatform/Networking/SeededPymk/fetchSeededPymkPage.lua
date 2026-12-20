-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Networking.SeededPymk.fetchSeededPymkPage
-- Decompile time: 4.07 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local FriendRecommendations = require(Parent.DataHydration.FriendsRecommendations).FriendRecommendations
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local Url = (require(Parent.Http)).Url
local getSeededPymkConfigKey = require(script.Parent.getSeededPymkConfigKey)
local u34 = UrlBuilder_3.new({
    path = "friend-recommendations/v1/seeded-recommendations",
    base = Url.APIS_URL,
    query = {seedUserId = "{seedUserId}"},
})

return function(a1, a2, a3)
    -- Line: 26
    -- upvalues: getSeededPymkConfigKey (val), Parent (val), SduiLoadTimer (val), getSduiApiStore (val)
    -- upvalues: SduiResponseType (val), u34 (val), FriendRecommendations (val)
    -- types: a1: string, a2: string, a3: string
    local u6 = getSeededPymkConfigKey(a1, a2)
    local seeded_recommendations_page = (require(Parent.ServiceContractsProto)).apppageplatform.friendrecommendations.seeded_recommendations_page
    local SeededPymk = SduiLoadTimer.createLoadTimer("SeededPymk")

    return (getSduiApiStore()).fetchIfNeeded({
        allowNoConfigsBuilt = true,
        clearOnEmptyResponse = true,
        replaceOnFetch = true,
        responseType = SduiResponseType.ProtobufJson,
        url = u34({seedUserId = a2}),
        surfaceKey = a3,
        configKey = u6,
        loadTimer = SeededPymk,
        apiProto = seeded_recommendations_page.SeededRecommendationsResponse,
        onSuccess = function(a1, a2)
            -- Line: 48
            -- upvalues: FriendRecommendations (upval), u6 (val), SeededPymk (val)
            -- types: a2: table?
            local v1 = FriendRecommendations.getStore(u6)
            local hydration_data = if not a2 then nil else a2.hydration_data
            local friend_recommendation = if not hydration_data then
                nil
            else
                hydration_data.friend_recommendation

            v1.replaceFriendRecommendations(
                if not friend_recommendation then
                    {}
                else
                    FriendRecommendations.mapFromProto(friend_recommendation)
            )

            SeededPymk.logRefreshComplete()
        end,
    })
end