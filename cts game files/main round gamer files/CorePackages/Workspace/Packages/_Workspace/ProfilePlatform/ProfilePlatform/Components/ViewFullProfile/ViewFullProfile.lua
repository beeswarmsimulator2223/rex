-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.ViewFullProfile.ViewFullProfile
-- Decompile time: 10.25 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local NavigationRodux = require(Parent.NavigationRodux)
local NavigateDown = NavigationRodux.Thunks.NavigateDown
local NavigateDownToViewUserProfile = NavigationRodux.Thunks.NavigateDownToViewUserProfile
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local UrlBase = require(Parent.UrlBuilder).UrlBase
local Constants = require(ProfilePlatform.Common.Constants)
local UIBlox = require(Parent.UIBlox)
local HorizontalPageMargin = UIBlox.App.Container.HorizontalPageMargin
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local makeViewGroupPage = require(ProfilePlatform.Utils.makeViewGroupPage)
local openViewGroupPage = require(ProfilePlatform.Utils.openViewGroupPage)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableGroupOverviewPane = SharedFlags.FFlagEnableGroupOverviewPane
local FFlagEnableGroupSidebarSdui = SharedFlags.FFlagEnableGroupSidebarSdui
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

function ViewFullProfile(a1)
    -- Line: 41
    -- upvalues: useProfileJsonComponent (val), Enums (val), useProfileWrapperContext (val)
    -- upvalues: useProfileAnalyticsContext (val), useDispatch (val), useLocalization (val), TextKeys (val), React (val)
    -- upvalues: FFlagEnableGroupOverviewPane (val), EventNames (val), NavigateDownToViewUserProfile (val)
    -- upvalues: AppPage (val), UrlBuilder (val), UrlBase (val), makeViewGroupPage (val)
    -- upvalues: FFlagEnableGroupSidebarSdui (val), openViewGroupPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), HorizontalPageMargin (val), Constants (val), Button (val)
    -- upvalues: ButtonType (val)
    local u6 = useProfileJsonComponent(Enums.Components.ViewFullProfile)

    if not u6 then
        u6 = {}
    end

    local u8 = useProfileWrapperContext()
    local profileId = u8.profileId
    local profileType = u8.profileType
    local u12 = useProfileAnalyticsContext()
    local u14 = useDispatch()
    local u21 = useLocalization({
        viewFullProfileLabel = TextKeys.ViewFullProfile,
        viewCommunityLabel = TextKeys.ViewCommunity,
    })
    local useMemo = React.useMemo
    local v1 = {}
    local type = if not FFlagEnableGroupOverviewPane then nil else u6.type
    v1[1] = u21
    v1[2] = if not FFlagEnableGroupOverviewPane then nil else profileType
    v1[3] = type
    local v2 = useMemo(
        function() -- Line: 53; upvalues: profileType (val), Enums (upval), u21 (val), u6 (val)
            if profileType == Enums.ProfileTypes.User then
                return u21.viewFullProfileLabel
            end

            if profileType == Enums.ProfileTypes.Community then
                if u6.type == Enums.ViewFullProfileTypes.Profile then
                    return u21.viewFullProfileLabel
                end

                if u6.type == Enums.ViewFullProfileTypes.Community then
                    return u21.viewCommunityLabel
                end
            end

            return u21.viewFullProfileLabel
        end,
        v1
    )
    local useCallback = React.useCallback
    local v3 = {}
    local type_2 = if not FFlagEnableGroupOverviewPane then nil else u6.type
    v3[1] = u14
    v3[2] = profileId
    v3[3] = u12
    v3[4] = u8
    v3[5] = if not FFlagEnableGroupOverviewPane then nil else profileType
    v3[6] = type_2

    return React.createElement(
        HorizontalPageMargin,
        {
            backgroundTransparency = 1,
            useAutomaticSizing = true,
            size = UDim2.fromScale(1, 0),
            layoutOrder = a1.layoutOrder,
        },
        {
            ViewFullProfileFrame = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = a1.layoutOrder,
                },
                {
                    UIPadding = React.createElement(
                        "UIPadding",
                        {PaddingTop = UDim.new(0, Constants.ADDITIONAL_PADDING)}
                    ),
                    ViewFullProfile = React.createElement(
                        Button,
                        {
                            buttonType = ButtonType.Secondary,
                            size = UDim2.new(1, 0, 0, Constants.CTA_BUTTON_HEIGHT),
                            onActivated = useCallback(
                                function()
                                    -- Line: 75
                                    -- upvalues: u12 (val), EventNames (upval), u8 (val), Enums (upval)
                                    -- upvalues: profileType (val), u14 (val), NavigateDownToViewUserProfile (upval)
                                    -- upvalues: profileId (val), u6 (val), AppPage (upval), UrlBuilder (upval)
                                    -- upvalues: UrlBase (upval), TextKeys (upval), makeViewGroupPage (upval)
                                    -- upvalues: FFlagEnableGroupSidebarSdui (upval), openViewGroupPage (upval)
                                    -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
                                    -- upvalues: NavigateDown (upval)
                                    u12.fireAnalyticsEvent(
                                        EventNames.ViewPlayerProfileButton,
                                        {
                                            absolutePosition = u8.sourceInfo.homepageCarouselAbsolutePosition,
                                            isHomePageCarousel = u8.sourceInfo.source
                                                == Enums.Sources.HomepageFriendsCarousel,
                                            source = u8.sourceInfo.source,
                                            isRecommendation = u8.sourceInfo.isRecommendation,
                                            recommendationContextType = u8.sourceInfo.recommendationContextType,
                                            recommendationRank = u8.sourceInfo.recommendationRank,
                                            recommendationSessionId = u8.sourceInfo.recommendationSessionId,
                                        }
                                    )

                                    if profileType == Enums.ProfileTypes.User then
                                        u14(NavigateDownToViewUserProfile(profileId))
                                        return
                                    end

                                    if profileType == Enums.ProfileTypes.Community then
                                        local v1 = if u6.type
                                            ~= Enums.ViewFullProfileTypes.Profile then
                                            makeViewGroupPage(profileId, nil, if not FFlagEnableGroupSidebarSdui then nil else u8.sourceInfo.source)
                                        else
                                            {
                                                name = AppPage.GenericWebPage,
                                                detail = UrlBuilder.new({base = UrlBase.WWW, path = ("profiles/%*"):format(profileId)})(),
                                                extraProps = {titleKey = TextKeys.Profile},
                                            }

                                        if FFlagEnableGroupSidebarSdui then
                                            openViewGroupPage(v1, u14)
                                            return
                                        end

                                        if FFlagSignalsNavP3Dispatch then
                                            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                                            return
                                        end

                                        u14(NavigateDown(v1))
                                    end
                                end,
                                v3
                            ),
                            text = v2,
                        }
                    ),
                }
            ),
        }
    )
end

return ViewFullProfile