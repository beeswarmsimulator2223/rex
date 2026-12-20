-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Tiles.ShareQRTile.ShareQRTileContainer
-- Decompile time: 2.79 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local NavigationRodux = require(Parent.NavigationRodux)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local Navigation = require(Parent.Navigation)
local AppPage = RobloxAppEnums.AppPage
local NavigateBack = NavigationRodux.Thunks.NavigateBack
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useNavigation = Navigation.useNavigation
local ShareQRTile = require(script.Parent.ShareQRTile)
local useSocialCarouselAnalytics = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local useSocialCarouselContext = require(SocialCarousel.Contexts.useSocialCarouselContext)
local Constants = require(SocialCarousel.Common.Constants)
local FFlagSocialCarouselShareQRBackToAddFriends = require(Parent.SharedFlags).FFlagSocialCarouselShareQRBackToAddFriends
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1)
    -- Line: 30
    -- upvalues: useNavigation (val), useDispatch (val), useSocialCarouselAnalytics (val)
    -- upvalues: useSocialCarouselContext (val), React (val), FFlagSocialCarouselShareQRBackToAddFriends (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateBack (val), AppPage (val)
    -- upvalues: Constants (val), ShareQRTile (val), Cryo (val)
    -- types: a1: table
    local u2 = useNavigation()
    local u4 = useDispatch()
    local u6 = useSocialCarouselAnalytics()
    local u8 = useSocialCarouselContext()
    local useCallback = React.useCallback
    local v1 = {u4, u2, a1.index, u6.shareQRPressed, u8.navigateToQRCodePage}
    local v2 = useCallback(
        function()
            -- Line: 37
            -- upvalues: u6 (val), a1 (val), FFlagSocialCarouselShareQRBackToAddFriends (upval)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u4 (val), NavigateBack (upval)
            -- upvalues: u2 (val), AppPage (upval), u8 (val), Constants (upval)
            u6.shareQRPressed(a1.index)

            local v1 = nil

            if FFlagSocialCarouselShareQRBackToAddFriends then
                function v1()
                    -- Line: 41
                    -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u4 (upval)
                    -- upvalues: NavigateBack (upval), u2 (upval), AppPage (upval)
                    if not FFlagSignalsNavP3Dispatch then
                        u4(NavigateBack(true))
                    else
                        NavigationCommands.back(true)
                    end

                    u2.navigate(AppPage.CoHubAddConnections)
                end
            end

            if u8.navigateToQRCodePage then
                u8.navigateToQRCodePage({
                    source = Constants.ANALYTICS.SRC.HOMEPAGE_FRIENDS_CAROUSEL,
                    onClose = v1,
                })
            end
        end,
        v1
    )

    React.useEffect(
        function() -- Line: 68; upvalues: u8 (val), Constants (upval)
            u8.onSuccessfulRender(Constants.ANALYTICS.UI_LOADING_EVENTS.SHARE_QR)
        end,
        {}
    )

    return React.createElement(
        ShareQRTile,
        Cryo.Dictionary.join(
            a1,
            {onActivated = v2}
        )
    )
end