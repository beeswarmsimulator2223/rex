-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Analytics.DiagEventsList
-- Decompile time: 6.11 ms

local Parent = (script:FindFirstAncestor("UserSearch")).Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local DiagEventTypes = SocialLuaAnalytics.Analytics.Enums.DiagEventTypes
local EventNames = require(script.Parent.EventNames)
local u17 = {}
u17.Done = game:DefineFastString("UserSearchLoadingTimeDoneStats", "UserSearchLoadingTimeDone")
u17.Failed = game:DefineFastString("UserSearchLoadingTimeFailedStats", "UserSearchLoadingTimeFailed")
local u30 = {}
u30.Done = game:DefineFastString("UserSearchLoadingTimeNextPageDoneStats", "UserSearchLoadingTimeNextPageDone")
u30.Failed = game:DefineFastString("UserSearchLoadingTimeNextPageFailedStats", "UserSearchLoadingTimeNextPageFailed")
local u43 = {Done = "UserSearchLoadedDone", Failed = "UserSearchLoadedFailed"}
local u44 = {Done = "UserSearchLoadedNextPageDone", Failed = "UserSearchLoadedNextPageFailed"}
local v1 = {}
v1[EventNames.PlayerFriendRequest] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("UserSearchPlayerFriendRequestCounter", "UserSearchPlayerFriendRequest"),
}
v1[EventNames.PlayerFriendAccept] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("UserSearchPlayerFriendAcceptCounter", "UserSearchPlayerFriendAccept"),
}
v1[EventNames.PlayerTileClick] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("UserSearchPlayerTileClickCounter", "UserSearchPlayerTileClick"),
}
v1[EventNames.PlayerTileImpressions] = {
    type = DiagEventTypes.Counter,
    name = game:DefineFastString("UserSearchPlayerTileImpressionsCounter", "UserSearchPlayerTileImpressions"),
    count = function(a1) -- Line: 45
        if a1 and a1.playerId then
            return #a1.playerId
        end

        return 0
    end,
}
v1[EventNames.UserSearchLoadingTime] = {
    type = DiagEventTypes.Stats,
    name = function(a1) -- Line: 51; upvalues: u30 (val), u17 (val)
        if a1.nextPage then
            return u30[a1.status]
        end

        return u17[a1.status]
    end,
    stats = function(a1) -- Line: 56
        return a1.loadingTime or 0
    end,
}
v1[EventNames.UserSearchLoaded] = {
    type = DiagEventTypes.Counter,
    name = function(a1) -- Line: 62; upvalues: u44 (val), u43 (val)
        if a1.nextPage then
            return u44[a1.status]
        end

        return u43[a1.status]
    end,
    platformSpecificity = SocialLuaAnalytics.Analytics.Enums.PlatformSpecificity.BucketsOnly,
}

return v1