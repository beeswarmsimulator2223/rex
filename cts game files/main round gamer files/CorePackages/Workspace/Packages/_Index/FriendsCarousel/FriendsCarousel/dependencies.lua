-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCarousel.FriendsCarousel.dependencies
-- Decompile time: 4.31 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local httpRequest = LuaSocialLibrariesDeps.httpRequest
local v1 = require(Parent.Loggers).Logger:new("FriendsCarousel")
local u21 = v1:new("FriendsCarousel Networking")
local v2 = game:DefineFastInt("FriendsCarouselHttpRetryCount", 3)
local getFFlagMigrateSocialNetworking = (require(Parent.SharedFlags)).getFFlagMigrateSocialNetworking
local v3 = httpRequest.config({
    requestFunction = function(a1, a2, a3) -- Line: 18; upvalues: u21 (val), getFFlagMigrateSocialNetworking (val), httpRequest (val)
        u21:info("Fetching: {}", (string.format("[ requestMethod = %q, url = %q ]", a2, a1)))

        if getFFlagMigrateSocialNetworking() then
            return httpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end

        return httpRequest.requestFunctions.HttpRbxApi(a1, a2, a3)
    end,
    postRequestFunction = function(a1, a2) -- Line: 26; upvalues: u21 (val)
        u21:debug("Returned: {}", (string.format("[ requestMethod = %q, url = %q, statusCode = %s ]", a2.requestMethod, a2.url, a1.StatusCode)))
    end,
    maxRetryCount = v2,
})
local RODUX_KEY = require(Parent_2.Common.Constants).RODUX_KEY
local v4 = LuaSocialLibrariesDeps.RoduxNetworking.config({keyPath = RODUX_KEY .. ".NetworkStatus", networkImpl = v3})
local UIBlox = require(Parent.UIBlox)

require(Parent.RobloxAppHooks)

return {
    logger = v1,
    SocialLuaAnalytics = SocialLuaAnalytics,
    Promise = require(Parent.Promise),
    UIBlox = UIBlox,
    Roact = require(Parent.Roact),
    React = require(Parent.React),
    Rodux = require(Parent.Rodux),
    RoactRodux = require(Parent.RoactRodux),
    t = require(Parent.t),
    Dash = require(Parent.Dash),
    llama = LuaSocialLibrariesDeps.llama,
    SocialLibraries = LuaSocialLibrariesDeps.SocialLibraries.config({}),
    SocialCommon = require(Parent.SocialCommon),
    RoduxNetworking = v4,
    NetworkingFriends = (require(Parent.FriendsNetworking)).config({roduxNetworking = v4}),
    NetworkingAliases = LuaSocialLibrariesDeps.NetworkingAliases.config({roduxNetworking = v4}),
    RoduxFriends = (require(Parent.FriendsRodux)).config({keyPath = RODUX_KEY .. ".Friends"}),
    RoduxAnalytics = SocialLuaAnalytics.Analytics.RoduxAnalytics.config({keyPath = RODUX_KEY .. ".Analytics"}),
    convertActions = require(Parent.SocialReducerAdaptors).convertActions,
    friendsActionAdaptor = require(Parent.SocialReducerAdaptors).friendsActionAdaptor,
    Text = require(Parent.AppCommonLib).Text,
    enumerate = require(Parent.enumerate),
    RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus,
    AnalyticsService = require(Parent.Analytics).Analytics.new(game:GetService("RbxAnalyticsService")),
    isSubjectToDesktopPolicies = require(Parent.SharedFlags).isSubjectToDesktopPolicies,
    isSubjectTo10ftPolicies = require(Parent_2.isSubjectTo10ftPolicies),
}