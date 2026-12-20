-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.SeededPymkCarousel.SeededPymkCarouselContainer
-- Decompile time: 3.18 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Contexts = (require(Parent.SocialLuaAnalytics)).Analytics.Enums.Contexts
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useProfileScrollContext = require(ProfilePlatform.Contexts.ProfileScrollContext.useProfileScrollContext)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local SeededPymkCarousel = require(script.Parent.SeededPymkCarousel)
local u37 = {source = "ProfilePYMKCarousel", context = Contexts.PlayerProfile}

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: useProfileWrapperContext (val), useProfileAnalyticsContext (val), useProfileScrollContext (val)
    -- upvalues: React (val), SeededPymkCarousel (val), AppPage (val), u37 (val)
    -- types: a1: table
    local v1 = useProfileWrapperContext()
    local v2 = useProfileAnalyticsContext()
    local v3 = useProfileScrollContext()
    local profileSessionId = v1.profileSessionId

    if profileSessionId == nil then
        return nil
    end

    return React.createElement(
        SeededPymkCarousel,
        {
            profileSessionId = profileSessionId,
            seedUserId = v1.profileId,
            appPage = AppPage.ProfilePlatform,
            analyticsSurface = u37,
            onRecommendationsShown = v3.requestFullView,
            scrollViewPositionChangedSignal = v2.scrollViewPositionChangedSignal,
            layoutOrder = a1.layoutOrder,
        }
    )
end)