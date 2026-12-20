-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Components.SduiFriendCarousel
-- Decompile time: 4.99 ms

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local findAnalyticsField = (require(Parent.SduiCoreSystem)).findAnalyticsField
local SocialCarousel = require(Parent.SocialCarousel)
local FlyoutSidePanelIXP = require(Parent.SharedExperimentDefinition).FlyoutSidePanelIXP
local OpenProfileQRCodePageBridge = require(SocialServerDrivenUi.System.OpenProfileQRCodePageBridge)
local FFlagFlyoutHideFriendsHeader = SocialCarousel.Flags.FFlagFlyoutHideFriendsHeader
local FFlagLuaAppCompositionAlways = SharedFlags.FFlagLuaAppCompositionAlways
local FFlagMobileGameJoinCardVideo = SharedFlags.FFlagMobileGameJoinCardVideo
local FFlagLuaAppFriendsSortHeaderByPosition = SharedFlags.FFlagLuaAppFriendsSortHeaderByPosition
local FFlagLuaAppHomeFriendsRemoveItemImpressions = SharedFlags.FFlagLuaAppHomeFriendsRemoveItemImpressions
local FFlagSocialCarouselShareQREnabled = SharedFlags.FFlagSocialCarouselShareQREnabled
local FIntLuaAppFriendsSortHeaderMaxHiddenPosition = SharedFlags.FIntLuaAppFriendsSortHeaderMaxHiddenPosition
local SORT_INDEX_SELECTION_ORDER_MULTIPLIER = DiscoveryTypes.Constants.SORT_INDEX_SELECTION_ORDER_MULTIPLIER
local SORT_SELECTION_ORDER_BASE = DiscoveryTypes.Constants.SORT_SELECTION_ORDER_BASE

local function getShouldHideCarouselHeader(a1)
    -- Line: 45
    -- upvalues: FIntLuaAppFriendsSortHeaderMaxHiddenPosition (val), FFlagFlyoutHideFriendsHeader (val)
    -- upvalues: FlyoutSidePanelIXP (val)
    -- types: a1: number
    if FIntLuaAppFriendsSortHeaderMaxHiddenPosition < a1 then
        return false
    end

    return FFlagFlyoutHideFriendsHeader and FlyoutSidePanelIXP.isFriendsSortHeaderHiddenInFlyoutIxp()
end

return function(a1)
    -- Line: 53
    -- upvalues: findAnalyticsField (val), React (val), SocialCarousel (val)
    -- upvalues: FFlagLuaAppHomeFriendsRemoveItemImpressions (val), SORT_SELECTION_ORDER_BASE (val)
    -- upvalues: SORT_INDEX_SELECTION_ORDER_MULTIPLIER (val), FFlagLuaAppFriendsSortHeaderByPosition (val)
    -- upvalues: FIntLuaAppFriendsSortHeaderMaxHiddenPosition (val), FFlagFlyoutHideFriendsHeader (val)
    -- upvalues: FlyoutSidePanelIXP (val), FFlagLuaAppCompositionAlways (val), FFlagSocialCarouselShareQREnabled (val)
    -- upvalues: OpenProfileQRCodePageBridge (val), FFlagMobileGameJoinCardVideo (val), AppPage (val)
    -- types: a1: table
    local analyticsData = a1.analyticsContext.analyticsData or {}
    local u13 = tonumber((findAnalyticsField("collectionPosition", analyticsData, -1))) or -1
    local useMemo = React.useMemo
    local v1 = {u13, a1.sduiContext.appPage, a1.sortId, a1.startRow}
    local v2 = useMemo(
        function() -- Line: 58; upvalues: u13 (val), a1 (val)
            return {
                sortIndex = u13,
                appPage = a1.sduiContext.appPage,
                sortId = a1.sortId,
                startRow = a1.startRow,
            }
        end,
        v1
    )
    local createElement = React.createElement
    local Entry = SocialCarousel.Entry
    local v3 = {
        unifiedLogging = {
            impressionTag = "HomeFriendCarousel",
            sortIndex = u13,
            appPage = a1.sduiContext.appPage,
            sortId = a1.sortId or "",
            scrollViewPositionChangedSignal = a1.scrollViewPositionChangedSignal,
            skipItemImpressionsLog = if not FFlagLuaAppHomeFriendsRemoveItemImpressions then nil else true,
        },
        sortAnalyticsData = v2,
        refreshSignal = a1.refreshSignal,
        selectionOrderBase = SORT_SELECTION_ORDER_BASE + u13 * SORT_INDEX_SELECTION_ORDER_MULTIPLIER,
        source = SocialCarousel.Constants.ANALYTICS.SRC.HOMEPAGE_FRIENDS_CAROUSEL,
    }
    v3.hideCarouselHeader = if not FFlagLuaAppFriendsSortHeaderByPosition then
        if not FFlagFlyoutHideFriendsHeader then
            nil
        else
            if not FlyoutSidePanelIXP.isFriendsSortHeaderHiddenInFlyoutIxp() then nil else true
    else
        if not (FIntLuaAppFriendsSortHeaderMaxHiddenPosition < u13) then
            FFlagFlyoutHideFriendsHeader and FlyoutSidePanelIXP.isFriendsSortHeaderHiddenInFlyoutIxp()
        else
            false
    v3.appCompositionEnabled = if not FFlagLuaAppCompositionAlways then
        a1.sduiContext.appCompositionEnabled
    else
        true
    v3.navigateToQRCodePage = if not FFlagSocialCarouselShareQREnabled then
        nil
    else
        OpenProfileQRCodePageBridge.requestOpen
    v3.isJoinCardVideoEnabled = if not FFlagMobileGameJoinCardVideo then
        nil
    else
        a1.sduiContext.appPage == AppPage.Home
    v3.videoPlaybackContext = if not FFlagMobileGameJoinCardVideo then
        nil
    else
        a1.sduiContext.videoPlaybackContext

    return createElement(Entry, v3)
end