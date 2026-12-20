-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.Analytics.DiagActionList
-- Decompile time: 2.88 ms

local Parent = (script:FindFirstAncestor("FriendsCarousel")).Parent
local DiagEventTypes = require(Parent.SocialLuaAnalytics).Analytics.Enums.DiagEventTypes
local EventNames = require(script.Parent.EventNames)
local FetchNames = require(script.Parent.FetchNames)
local u22 = {}
u22.Done = game:DefineFastString("AllFriendsCarouselLoadingTimeDoneStats", "AllFriendsCarouselLoadingTimeDone")
u22.Failed = game:DefineFastString("AllFriendsCarouselLoadingTimeFailedStats", "AllFriendsCarouselLoadingTimeFailed")
local u35 = {}
u35.Done = game:DefineFastString("AllFriendsNextPageCarouselLoadingTimeDoneStats", "AllFriendsNextPageCarouselLoadingTimeDone")
u35.Failed = game:DefineFastString("AllFriendsNextPageCarouselLoadingTimeFailedStats", "AllFriendsNextPageCarouselLoadingTimeFailed")
local u48 = {}
u48.Done = game:DefineFastString("OnlineFriendsCarouselLoadingTimeDoneStats", "OnlineFriendsCarouselLoadingTimeDone")
u48.Failed = game:DefineFastString("OnlineFriendsCarouselLoadingTimeFailedStats", "OnlineFriendsCarouselLoadingTimeFailed")
local u61 = {}
u61.Done = game:DefineFastString("OldAllFriendsCarouselLoadingTimeDoneStats", "OldAllFriendsCarouselLoadingTimeDone")
u61.Failed = game:DefineFastString("OldAllFriendsCarouselLoadingTimeFailedStats", "OldAllFriendsCarouselLoadingTimeFailed")
local u79 = game:DefineFastString("FriendsCarouselUILoadingTimeStats", "FriendsCarouselUILoadingTime")
local v1 = game:DefineFastString("OnlineFriendsRefetchOnPresenceUpdateCounter", "OnlineFriendsRefetchOnPresenceUpdate")
local v2 = game:DefineFastString("OnlineFriendsRefetchOnFriendshipUpdateCounter", "OnlineFriendsRefetchOnFriendshipUpdate")
local v3 = {}
v3[EventNames.CarouselLoadedWithUsers] = {name = game:DefineFastString("FriendsCarouselLoadedWithUsers", "FriendsCarouselLoadedWithUsers")}
v3[EventNames.UserPressed] = {name = game:DefineFastString("FriendsCarouselUserPressed", "FriendsCarouselUserPressed")}
v3[EventNames.RequestFriendship] = {
    name = game:DefineFastString("FriendsCarouselRequestFriendship", "FriendsCarouselRequestFriendship"),
}
v3[EventNames.RevokeFriendRequest] = {
    name = game:DefineFastString("FriendsCarouselRevokeFriendRequest", "FriendsCarouselRevokeFriendRequest"),
}
v3[EventNames.ViewAllFriends] = {
    name = game:DefineFastString("HomePageNavigationViewAllFriends", "HomePageNavigationFriendsLanding"),
}
v3[EventNames.ViewAddFriends] = {name = game:DefineFastString("HomePageNavigationViewAddFriends", "AddFriendsHomeEntry")}
v3[EventNames.PaginatedFriendsCarouselLoadingTime] = {
    type = DiagEventTypes.Stats,
    name = function(a1) -- Line: 71; upvalues: FetchNames (val), u35 (val), u22 (val), u48 (val)
        if a1.fetch ~= FetchNames.AllFriends then
            return u48[a1.status]
        end

        if a1.nextPage then
            return u35[a1.status]
        end

        return u22[a1.status]
    end,
    stats = function(a1) -- Line: 78
        return a1.loadingTime or 0
    end,
}
v3[EventNames.FriendsEndpointLoadingTime] = {
    type = DiagEventTypes.Stats,
    name = function(a1) -- Line: 84; upvalues: u61 (val)
        return u61[a1.status]
    end,
    stats = function(a1) -- Line: 87
        return a1.loadingTime or 0
    end,
}
v3[EventNames.FriendsCarouselUILoadingTime] = {
    type = DiagEventTypes.Stats,
    name = function(a1) -- Line: 93; upvalues: u79 (val)
        return (("%*_%*"):format(u79, a1.fetch))
    end,
    stats = function(a1) -- Line: 96
        return a1.loadingTime or 0
    end,
}
v3[EventNames.OnlineFriendsRefetchOnPresenceUpdate] = {type = DiagEventTypes.Counter, name = v1}
v3[EventNames.OnlineFriendsRefetchOnFriendshipUpdate] = {type = DiagEventTypes.Counter, name = v2}

return v3