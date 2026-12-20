-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Navigation.ProfilePlatformNavigatorWithProviders
-- Decompile time: 7.42 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local AppCommonLib = require(Parent.AppCommonLib)
local SubPages = (require(Parent.SocialLuaAnalytics)).Analytics.Enums.SubPages
local initializeProfileAnalytics = require(ProfilePlatform.Analytics.initializeProfileAnalytics)
local ProfileAnalyticsContext = require(ProfilePlatform.Contexts.ProfileAnalyticsContext)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local ProfileScrollContextProvider = require(ProfilePlatform.Contexts.ProfileScrollContext.ProfileScrollContextProvider)
local HttpService = game:GetService("HttpService")
local FFlagProfilePlatformEnableImpressions = require(Parent.SharedFlags).FFlagProfilePlatformEnableImpressions
local ProfilePlatformNavigator = require(script.Parent.ProfilePlatformNavigator)

local function u52(a1)
    -- Line: 18
    -- upvalues: FFlagProfilePlatformEnableImpressions (val), React (val), useProfileWrapperContext (val)
    -- upvalues: AppCommonLib (val), HttpService (val), initializeProfileAnalytics (val), SubPages (val), Cryo (val)
    -- upvalues: ProfileAnalyticsContext (val), ProfileScrollContextProvider (val), ProfilePlatformNavigator (val)
    local u5 = if not FFlagProfilePlatformEnableImpressions then React.createRef() else nil
    local u7 = useProfileWrapperContext()
    local profileId = u7.profileId
    local u14 = if not FFlagProfilePlatformEnableImpressions then nil else AppCommonLib.Signal.new()

    return React.createElement(
        ProfileAnalyticsContext.Provider,
        {
            value = React.useMemo(
                function()
                    -- Line: 27
                    -- upvalues: FFlagProfilePlatformEnableImpressions (upval), u5 (val), HttpService (upval)
                    -- upvalues: initializeProfileAnalytics (upval), u7 (val), profileId (val), SubPages (upval)
                    -- upvalues: Cryo (upval), u14 (val)
                    if not FFlagProfilePlatformEnableImpressions and u5.current == nil then
                        u5.current = HttpService:GenerateGUID(false)
                    end

                    local v1 = initializeProfileAnalytics()
                    local updateInfoForAllEvents = v1.updateInfoForAllEvents
                    local v2 = {}
                    local profileSessionId = if not FFlagProfilePlatformEnableImpressions then
                        if not u7.sessionIdOverride then u5.current else u7.sessionIdOverride
                    else
                        u7.profileSessionId
                    v2.profileSessionId = profileSessionId
                    v2.profileId = profileId
                    v2.profileType = u7.profileType
                    v2.subpage = SubPages.PeekView

                    updateInfoForAllEvents(v2)

                    if FFlagProfilePlatformEnableImpressions then
                        return (Cryo.Dictionary.join(
                            v1,
                            {scrollViewPositionChangedSignal = u14}
                        ))
                    end

                    return v1
                end,
                {profileId, u7.sessionIdOverride}
            ),
        },
        {
            React.createElement(
                ProfileScrollContextProvider,
                nil,
                {React.createElement(ProfilePlatformNavigator, a1)}
            ),
        }
    )
end

local v1 = React.PureComponent:extend("ProfilePlatformNavigatorWithProviders")

function v1.render(a1) -- Line: 61; upvalues: React (val), u52 (val)
    return React.createElement(u52, a1.props)
end

v1.router = ProfilePlatformNavigator.router

return v1