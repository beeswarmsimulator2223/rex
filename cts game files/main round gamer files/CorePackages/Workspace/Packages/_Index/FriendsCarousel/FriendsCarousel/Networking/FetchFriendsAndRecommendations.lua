-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.Networking.FetchFriendsAndRecommendations
-- Decompile time: 4.93 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local dependencies = require(Parent_2.dependencies)
local NetworkingFriends = dependencies.NetworkingFriends
local NetworkingAliases = dependencies.NetworkingAliases
local Promise = dependencies.Promise
local Dash = dependencies.Dash
local EventNames = (require(Parent_2.Analytics)).EventNames
local Analytics = require(Parent_2.Analytics).Analytics
local FetchNames = require(Parent_2.Analytics.FetchNames)
local RetrievalStatus = require(Parent.UIBlox).App.Loading.Enum.RetrievalStatus
local UserSorts = require(Parent_2.Common.UserSorts)
local Timers = require(Parent.SocialLuaAnalytics).Analytics.Timing.Timers
local u47 = dependencies.logger:new("FriendsCarousel/" .. script.Name)
local u48 = 0

return function(a1)
    -- Line: 34
    -- upvalues: Analytics (val), Timers (val), NetworkingFriends (val), UserSorts (val), u48 (ref), Dash (val)
    -- upvalues: EventNames (val), RetrievalStatus (val), FetchNames (val), NetworkingAliases (val), Promise (val)
    -- upvalues: u47 (val)
    -- types: a1: table?
    return function(a1_2)
        -- Line: 35
        -- upvalues: Analytics (upval), Timers (upval), NetworkingFriends (upval), UserSorts (upval), u48 (upval)
        -- upvalues: a1 (val), Dash (upval), EventNames (upval), RetrievalStatus (upval), FetchNames (upval)
        -- upvalues: NetworkingAliases (upval), Promise (upval), u47 (upval)
        local v1 = tostring((a1_2:getState()).LocalUserId)
        local fireAnalyticsEvent = Analytics({infoForAllEvents = {uid = v1}}).fireAnalyticsEvent
        local u13 = Timers()
        local u15 = u13.start()

        return (a1_2:dispatch(
            (NetworkingFriends.GetFriendsFromUserId.API(
                v1,
                {userSort = UserSorts.StatusFrequents}
            ))
        )):andThen(function(a1_3)
            -- Line: 49
            -- upvalues: u48 (upval), a1 (upval), Dash (upval), u13 (val), u15 (val), fireAnalyticsEvent (val)
            -- upvalues: EventNames (upval), RetrievalStatus (upval), FetchNames (upval), a1_2 (val)
            -- upvalues: NetworkingAliases (upval), Promise (upval), u47 (upval)
            local data = a1_3.responseBody.data
            local v1 = data and #data or 0
            u48 = if not a1 then u48 else if not a1.refresh then u48 else u48 + 1
            local v2 = u13.stop(u15)

            fireAnalyticsEvent(
                EventNames.FriendsEndpointLoadingTime,
                {
                    status = RetrievalStatus.Done.rawValue(),
                    loadingTime = v2,
                    fetch = FetchNames.OldAllFriends,
                }
            )

            ;((a1_2:dispatch(
                (NetworkingAliases.GetTagsFromUserIds.API(
                    if not data then
                        {}
                    else
                        Dash.map(
                            data,
                            function(a1) -- Line: 54
                                return a1.id
                            end
                        )
                ))
            )):andThen(function() -- Line: 69; upvalues: Promise (upval)
                return Promise.resolve()
            end)):catch(function(a1) -- Line: 72; upvalues: u47 (upval)
                u47:info((("GetTagsFromUserIds failed: %*"):format(a1)))
            end)

            if fireAnalyticsEvent then
                fireAnalyticsEvent(
                    EventNames.CarouselLoadedWithUsers,
                    {
                        recommendationCount = 0,
                        recommendationLimit = true,
                        fetchedRecommendations = false,
                        friendCount = v1,
                        refreshCount = u48,
                    }
                )
            end

            return Promise.resolve(data)
        end)
    end
end