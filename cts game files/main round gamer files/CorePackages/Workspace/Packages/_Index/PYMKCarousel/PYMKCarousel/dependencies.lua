-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.dependencies
-- Decompile time: 3.90 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local Parent = PYMKCarousel.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local Lumberyak = require(Parent.Lumberyak)
local httpRequest = LuaSocialLibrariesDeps.httpRequest
local u21 = game:DefineFastFlag("MigratePymkCarouselHttpRequestToRequestInternal", false)
local ChallengeRequestWrapper = (require(Parent.GenericChallenges)).Middleware.ChallengeRequestWrapper
local v1 = game:DefineFastFlag("EnablePymkCarouselChallengeInterceptor", false)
local u41 = Lumberyak.Logger.new(nil, "PYMKCarousel"):new("PYMKCarousel Networking")
local v2 = game:DefineFastInt("PYMKCarouselHttpRetryCount", 3)
local v3 = httpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 19; upvalues: u41 (val), u21 (val), httpRequest (val)
        u41:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))

        if u21 then
            return httpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end

        return httpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
    postRequestFunction = function(a1, a2) -- Line: 26; upvalues: u41 (val)
        u41:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s, body = %s ]", a2.requestMethod, a2.url, a1.StatusCode, a1.Body)))
    end,
    maxRetryCount = v2,
})
local RODUX_KEY = require(PYMKCarousel.Common.Constants).RODUX_KEY
local v4 = LuaSocialLibrariesDeps.RoduxNetworking.config({
    keyPath = RODUX_KEY .. ".NetworkStatus",
    networkImpl = if not v1 then v3 else ChallengeRequestWrapper(v3),
})

return {
    SocialLuaAnalytics = SocialLuaAnalytics,
    UIBlox = require(Parent.UIBlox),
    Roact = require(Parent.Roact),
    React = require(Parent.React),
    Rodux = require(Parent.Rodux),
    RoactRodux = require(Parent.RoactRodux),
    Result = require(Parent.Result),
    llama = LuaSocialLibrariesDeps.llama,
    Dash = require(Parent.Dash),
    RoduxNetworking = v4,
    RoduxFriends = (require(Parent.FriendsRodux)).config({keyPath = RODUX_KEY .. ".Friends"}),
    RoduxUsers = LuaSocialLibrariesDeps.RoduxUsers.config({keyPath = RODUX_KEY .. ".Users"}),
    NetworkingFriendsEnums = require(Parent.FriendsNetworking).Enums,
    NetworkingFriends = (require(Parent.FriendsNetworking)).config({roduxNetworking = v4}),
    RoduxAnalytics = SocialLuaAnalytics.Analytics.RoduxAnalytics.config({keyPath = RODUX_KEY .. ".Analytics"}),
    Players = game:GetService("Players"),
    convertActions = require(Parent.SocialReducerAdaptors).convertActions,
    usersActionAdaptor = require(Parent.SocialReducerAdaptors).usersActionAdaptor,
    friendsActionAdaptor = require(Parent.SocialReducerAdaptors).friendsActionAdaptor,
    SocialCommon = require(Parent.SocialCommon),
    SocialLibraries = LuaSocialLibrariesDeps.SocialLibraries.config({}),
    Hooks = {
        useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector,
        useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch,
        useLocalization = require(Parent.Localization).Hooks.useLocalization,
        dependencyArray = require(Parent.RoactUtils).Hooks.dependencyArray,
    },
    LocalizationProvider = require(Parent.Localization).LocalizationProvider,
    enumerate = require(Parent.enumerate),
    getFFlagPYMKAddFriendsEntry = require(Parent.SharedFlags).getFFlagPYMKAddFriendsEntry,
}