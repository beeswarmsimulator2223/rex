-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useFlyoutNavigationItems
-- Decompile time: 19.62 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local Constants = require(script.Parent.Parent.Constants)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useHomeSortDropDownOptions = require(Parent.Home.useHomeSortDropDownOptions)
local SharedFlags = require(Parent.SharedFlags)
local GetFFlagPlatformEventEnabled = SharedFlags.GetFFlagPlatformEventEnabled
local GetFStringPlatformEventUrl = SharedFlags.GetFStringPlatformEventUrl
local FFlagEnableBlackbird = SharedFlags.FFlagEnableBlackbird
local FFlagEnableBlackbirdOnFlyoutMenu = SharedFlags.FFlagEnableBlackbirdOnFlyoutMenu
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck
local FFlagEnableRMOnMorePageGUAC = SharedFlags.FFlagEnableRMOnMorePageGUAC
local FFlagEnableRMOnMorePageForAll = SharedFlags.FFlagEnableRMOnMorePageForAll
local FFlagLuaAppFixNotificationBadgeCountsSync = SharedFlags.FFlagLuaAppFixNotificationBadgeCountsSync
local FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore = SharedFlags.FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore
local useFriendRequestsBadgeCount = if not FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
    nil
else
    require(script.Parent.useFriendRequestsBadgeCount)
local FFlagEnableArgus = SharedFlags.FFlagEnableArgus
local FFlagArgoEnableMoments = SharedFlags.FFlagArgoEnableMoments
local FFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagLuaAppEnableSduiHomePage
local FFlagFlyoutFilterWebViewsAndBrowserLinks = SharedFlags.FFlagFlyoutFilterWebViewsAndBrowserLinks
local FFlagFlyoutSidePanelTradesEntry = require(script.Parent.Parent.Flags.FFlagFlyoutSidePanelTradesEntry)
local FFlagFlyoutHideSortDeeplinkItems = require(script.Parent.Parent.Flags.FFlagFlyoutHideSortDeeplinkItems)
local FFlagEnableTradesEntryForNonPremium = SharedFlags.FFlagEnableTradesEntryForNonPremium
local MomentsCommon = require(Parent.MomentsCommon)
local useMomentsGating = MomentsCommon.Hooks.useMomentsGating
local canRenderNativeMoments = MomentsCommon.canRenderNativeMoments
local FlyoutContentSettings = require(script.Parent.Parent.Config.FlyoutContentSettings)

local function updateNotifications(a1, a2, a3, a4, a5)
    -- Line: 37
    -- upvalues: FlyoutContentSettings (val), FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore (val)
    -- upvalues: FFlagLuaAppFixNotificationBadgeCountsSync (val)
    -- types: a5: number?
    local MorePageSettings = 0

    if a1.itemType == FlyoutContentSettings.ItemType.Settings then
        MorePageSettings = a2.MorePageSettings
    elseif a1.itemType == FlyoutContentSettings.ItemType.Connections then
        MorePageSettings = if not FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
            if not FFlagLuaAppFixNotificationBadgeCountsSync then a2.MorePageFriends else a3
        else
            a5 or 0
    elseif a1.itemType == FlyoutContentSettings.ItemType.Messages then
        MorePageSettings = if not FFlagLuaAppFixNotificationBadgeCountsSync then
            a2.MorePageMessages
        else
            a4
    end

    if MorePageSettings > 0 then
        if not a1.notificationCount or a1.notificationCount ~= MorePageSettings then
            a1.notificationCount = MorePageSettings
        end
    end
end

local function shouldSkipLibraryItem(a1, a2, a3)
    -- Line: 64
    -- upvalues: FlyoutContentSettings (val), FFlagFlyoutHideSortDeeplinkItems (val)
    -- upvalues: FFlagFlyoutFilterWebViewsAndBrowserLinks (val), FFlagEnableTradesEntryForNonPremium (val)
    -- upvalues: FFlagEnableBlackbird (val), FFlagEnableBlackbirdOnFlyoutMenu (val)
    -- types: a1: string, a3: table
    if a2 == nil then
        return true
    end

    if a1 == FlyoutContentSettings.ItemType.AdjustScreen and not a3.supportsOverscan then
        return true
    end

    if FFlagFlyoutHideSortDeeplinkItems and FlyoutContentSettings.itemIsGameSortDeeplink(a2) then
        return true
    end

    if FFlagFlyoutFilterWebViewsAndBrowserLinks
        and not a3.webViewSupported
        and FlyoutContentSettings.itemRequiresWebView(a2, a3.externalBrowserAllowed) then
        return true
    end

    if a1 == FlyoutContentSettings.ItemType.Favorites and not a3.hasFavoritesData then
        return true
    end

    if a1 == FlyoutContentSettings.ItemType.ContinuePlaying and not a3.hasContinueData then
        return true
    end

    if a1 == FlyoutContentSettings.ItemType.Premium and a3.disablePremiumEntrypoint then
        return true
    end

    if a1 == FlyoutContentSettings.ItemType.GiftCards and a3.hideGiftCards then
        return true
    end

    if a1 == FlyoutContentSettings.ItemType.Redeem and not a3.redeemTileEnabled then
        return true
    end

    if a1 == FlyoutContentSettings.ItemType.Trades
        and not a3.hasPaidTradingAccess
        and not FFlagEnableTradesEntryForNonPremium then
        return true
    end

    if FFlagEnableBlackbird and FFlagEnableBlackbirdOnFlyoutMenu then
        if a1 == FlyoutContentSettings.ItemType.Premium then
            return true
        end

        if a1 == FlyoutContentSettings.ItemType.Blackbird and a3.disableBlackbirdEntrypoints then
            return true
        end
    end

    return false
end

return function()
    -- Line: 110
    -- upvalues: Constants (val), useSelector (val), FFlagLuaAppFixNotificationBadgeCountsSync (val)
    -- upvalues: FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore (val), useFriendRequestsBadgeCount (val)
    -- upvalues: FFlagLuaAppEnableSduiHomePage (val), useHomeSortDropDownOptions (val), React (val), useAppPolicy (val)
    -- upvalues: FFlagFlyoutFilterWebViewsAndBrowserLinks (val), FFlagFlyoutSidePanelTradesEntry (val)
    -- upvalues: FFlagEnableBlackbirdCheck (val), useMomentsGating (val), FFlagEnableRMOnMorePageGUAC (val)
    -- upvalues: FlyoutContentSettings (val), shouldSkipLibraryItem (val), updateNotifications (val)
    -- upvalues: GetFFlagPlatformEventEnabled (val), GetFStringPlatformEventUrl (val), FFlagEnableArgus (val)
    -- upvalues: FFlagArgoEnableMoments (val), FFlagEnableRMOnMorePageForAll (val), canRenderNativeMoments (val)
    -- upvalues: AppPage (val)
    local u48, u49, v1, v2
    local FLYOUT_DEFAULT_POLICY = Constants.FLYOUT_DEFAULT_POLICY
    local u4 = useSelector(function(a1) -- Line: 114
        return a1.NotificationBadgeCounts
    end)
    local u7 = useSelector(function(a1) -- Line: 118; upvalues: FFlagLuaAppFixNotificationBadgeCountsSync (upval)
        if not FFlagLuaAppFixNotificationBadgeCountsSync then
            return 0
        end

        local FriendsCarousel = a1.FriendsCarousel
        local Friends = FriendsCarousel
            and FriendsCarousel.Friends and FriendsCarousel.Friends.requests

        return Friends and Friends.receivedCount or 0
    end)
    local u10 = useSelector(function(a1) -- Line: 127; upvalues: FFlagLuaAppFixNotificationBadgeCountsSync (upval)
        if not FFlagLuaAppFixNotificationBadgeCountsSync then
            return 0
        end

        return a1.SocialTab and a1.SocialTab.UnreadConversationCount or 0
    end)
    local u20 = if not FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then
        nil
    else
        useFriendRequestsBadgeCount(if not FFlagLuaAppFixNotificationBadgeCountsSync then u4.MorePageFriends or 0 else u7)

    if not FFlagLuaAppEnableSduiHomePage then
        local sorts
        local v3 = useSelector(function(a1) -- Line: 159
            return a1.OmniRecommendations and a1.OmniRecommendations.Home
        end)

        if not v3 then
            sorts = {}
        else
            sorts = v3.sorts

            if not sorts then
                sorts = {}
            end
        end

        local v4 = {sorts}
        v2, v1 = React.useMemo(
            function() -- Line: 163; upvalues: sorts (val), Constants (upval)
                local v1 = nil
                local v2 = nil

                for k, v in pairs(sorts) do
                    if v.topicId == Constants.SORT_ID_CONTINUE_PLAYING then
                        v1 = true
                    elseif v.topicId == Constants.SORT_ID_FAVORITES then
                        v2 = true
                    end
                end

                return v1, v2
            end,
            v4
        )
        u48 = v2
        u49 = v1
    else
        local v5
        local u25 = useHomeSortDropDownOptions()
        v1 = {u25}
        v5, v2 = React.useMemo(
            function() -- Line: 147; upvalues: u25 (val), Constants (upval)
                local v1 = nil
                local v2 = nil

                for i, j in u25 do
                    if j.topicId == Constants.SORT_ID_CONTINUE_PLAYING then
                        v1 = true
                    elseif j.topicId == Constants.SORT_ID_FAVORITES then
                        v2 = true
                    end
                end

                return v1, v2
            end,
            v1
        )
        u48 = v5
        u49 = v2
    end

    local u52 = useAppPolicy(function(a1) -- Line: 176
        return a1.getDisablePremiumEntrypoint() or false
    end)
    local u55 = useAppPolicy(function(a1) -- Line: 179
        return a1.getDisableBlackbirdEntrypoints() or false
    end)
    v2 = useAppPolicy(function(a1) -- Line: 182
        return a1.getGiftCardSourceRefOverride()
    end)
    local u61 = useAppPolicy(function(a1) -- Line: 185
        return a1.getRedeemTileEnabled()
    end)
    local u64 = useAppPolicy(function(a1) -- Line: 188
        return a1.getLearnPlaceEnabled()
    end)
    local u67 = useAppPolicy(function(a1) -- Line: 191
        return a1.getSupportsOverscan()
    end)
    local u72 = if not FFlagFlyoutFilterWebViewsAndBrowserLinks then
        true
    else
        useAppPolicy(function(a1) -- Line: 195
            return a1.getWebViewSupport()
        end)
    local u77 = if not FFlagFlyoutFilterWebViewsAndBrowserLinks then
        false
    else
        useAppPolicy(function(a1) -- Line: 200
            return a1.shouldUseExternalBrowserForMorePageItem()
        end)
    local u82 = if not FFlagFlyoutSidePanelTradesEntry then
        false
    else
        useSelector(function(a1) -- Line: 206; upvalues: FFlagEnableBlackbirdCheck (upval)
            local v1 = a1.Users[a1.LocalUserId]

            if not v1 then
                return false
            end

            local v2 = v1.membership == Enum.MembershipType.Premium
            local v3 = FFlagEnableBlackbirdCheck and v1.hasRobloxSubscription == true

            return v2 or v3
        end)
    local u84 = useMomentsGating()
    local isAmpPolicyEnabled = u84.isAmpPolicyEnabled
    local u88 = if not FFlagEnableRMOnMorePageGUAC then true else isAmpPolicyEnabled
    local u95 = not v2

    if not u95 then
        u95 = v2 == ""
    end

    local useMemo_3 = React.useMemo
    local v6 = {}
    local v7 = u48
    v6[1] = u49
    v6[2] = v7
    v6[3] = FLYOUT_DEFAULT_POLICY
    v6[4] = u4
    v6[5] = u52
    v6[6] = u55
    v6[7] = u95
    v6[8] = if not FFlagFlyoutFilterWebViewsAndBrowserLinks then nil else u72
    v6[9] = if not FFlagFlyoutFilterWebViewsAndBrowserLinks then nil else u77
    v6[10] = if not FFlagFlyoutSidePanelTradesEntry then nil else u82
    v6[11] = u88
    v6[12] = u64
    v6[13] = u67
    v6[14] = u84
    v6[15] = if not FFlagLuaAppFixNotificationBadgeCountsSync then nil else u7
    v6[16] = if not FFlagLuaAppFixNotificationBadgeCountsSync then nil else u10
    v6[17] = if not FFlagLuaAppFriendRequestBadgeUseFriendsRequestsStore then nil else u20

    return (useMemo_3(
        function()
            -- Line: 222
            -- upvalues: u49 (ref), u48 (ref), u52 (val), u95 (val), u61 (val), u82 (val), u55 (val), u72 (val)
            -- upvalues: u77 (val), u67 (val), FLYOUT_DEFAULT_POLICY (val), FlyoutContentSettings (upval)
            -- upvalues: shouldSkipLibraryItem (upval), updateNotifications (upval), u4 (val), u7 (val), u10 (val)
            -- upvalues: u20 (val), GetFFlagPlatformEventEnabled (upval), GetFStringPlatformEventUrl (upval), u64 (val)
            -- upvalues: FFlagEnableArgus (upval), FFlagArgoEnableMoments (upval), u84 (val)
            -- upvalues: FFlagEnableRMOnMorePageForAll (upval), u88 (val)
            -- upvalues: FFlagFlyoutFilterWebViewsAndBrowserLinks (upval), canRenderNativeMoments (upval)
            -- upvalues: AppPage (upval)
            local AdditionalNavigation, MyLibrary, v1, v2, v3, v4, v5, v6, v7, v8
            local dispatch = 0

            while true do
                if dispatch < 4 then
                    v1 = {}
                    v2 = {}
                    v4 = {
                        hasFavoritesData = u49,
                        hasContinueData = u48,
                        disablePremiumEntrypoint = u52,
                        hideGiftCards = u95,
                        redeemTileEnabled = u61,
                        hasPaidTradingAccess = u82,
                        disableBlackbirdEntrypoints = u55,
                        webViewSupported = u72,
                        externalBrowserAllowed = u77,
                        supportsOverscan = u67,
                    }
                    MyLibrary = FLYOUT_DEFAULT_POLICY.MyLibrary
                    v5 = nil
                    v6 = nil
                    local dispatchExit = nil

                    for m, i5 in MyLibrary, v5, v6 do
                        local dispatch2 = 1

                        while true do
                            if not (dispatch2 < 2) then
                                v8 = table.clone(v7)
                                updateNotifications(v8, u4, u7, u10, u20)
                                table.insert(v1, v8)
                                break
                            end

                            v7 = FlyoutContentSettings.ItemInfo[i5]

                            if shouldSkipLibraryItem(i5, v7, v4) then
                                break
                            else
                                dispatch2 = 2
                            end
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    dispatch = 4
                else
                    if not (dispatch < 38) then
                        return {myLibraryItems = v1, additionalNavigationItems = v2}
                    end

                    AdditionalNavigation = FLYOUT_DEFAULT_POLICY.AdditionalNavigation
                    v5 = nil
                    v6 = nil
                    local dispatchExit2 = nil

                    for i6, i7 in AdditionalNavigation, v5, v6 do
                        local dispatch3 = 5

                        while true do
                            if dispatch3 < 21 then
                                if dispatch3 < 13 then
                                    if dispatch3 < 9 then
                                        if dispatch3 < 7 then
                                            if not (dispatch3 < 6) then
                                                break
                                            end

                                            v7 = FlyoutContentSettings.ItemInfo[i7]
                                            dispatch3 = if v7 ~= nil then 7 else 6
                                        elseif dispatch3 < 8 then
                                            dispatch3 = if i7
                                                ~= FlyoutContentSettings.ItemType.Events then
                                                14
                                            else
                                                8
                                        else
                                            v8 = GetFFlagPlatformEventEnabled()
                                            dispatch3 = if not v8 then 12 else 9
                                        end
                                    elseif dispatch3 < 11 then
                                        if dispatch3 < 10 then
                                            dispatch3 = if GetFStringPlatformEventUrl() ~= "" then 11 else 10
                                        else
                                            v8 = false
                                            dispatch3 = 12
                                        end
                                    elseif dispatch3 < 12 then
                                        v8 = true
                                        dispatch3 = 12
                                    elseif not v8 then
                                        break
                                    else
                                        dispatch3 = 13
                                    end
                                elseif dispatch3 < 17 then
                                    if dispatch3 < 15 then
                                        dispatch3 = if dispatch3 < 14 then
                                            27
                                        else
                                            if i7 ~= FlyoutContentSettings.ItemType.Learn then
                                                17
                                            else
                                                15
                                    elseif not (dispatch3 < 16) then
                                        dispatch3 = 27
                                    elseif not u64 then
                                        break
                                    else
                                        dispatch3 = 16
                                    end
                                elseif dispatch3 < 19 then
                                    dispatch3 = if dispatch3 < 18 then
                                        if i7 ~= FlyoutContentSettings.ItemType.Moments then 27 else 18
                                    else
                                        if not FFlagEnableArgus then 20 else 19
                                elseif not (dispatch3 < 20) then
                                    dispatch3 = if u84 == nil then 22 else 21
                                elseif FFlagArgoEnableMoments then
                                    break
                                else
                                    dispatch3 = 20
                                end
                            elseif dispatch3 < 29 then
                                if dispatch3 < 25 then
                                    if dispatch3 < 23 then
                                        if not (dispatch3 < 22) then
                                            dispatch3 = if u84 == nil then 24 else 23
                                        elseif not u84.isSupportedOnPlatform then
                                            break
                                        else
                                            dispatch3 = 22
                                        end
                                    elseif dispatch3 < 24 then
                                        dispatch3 = if u84.isFlyoutEntryEnabled then 27 else 24
                                    else
                                        v8 = FFlagEnableRMOnMorePageForAll
                                        dispatch3 = if v8 then 26 else 25
                                    end
                                elseif not (dispatch3 < 27) then
                                    dispatch3 = if dispatch3 < 28 then
                                        if not FFlagFlyoutFilterWebViewsAndBrowserLinks then 30 else 28
                                    else
                                        if u72 then 30 else 29
                                elseif dispatch3 < 26 then
                                    v8 = u88
                                    dispatch3 = 26
                                elseif not v8 then
                                    break
                                else
                                    dispatch3 = 27
                                end
                            elseif dispatch3 < 33 then
                                if not (dispatch3 < 31) then
                                    dispatch3 = if dispatch3 < 32 then
                                        if u84 == nil then 36 else 32
                                    else
                                        if not canRenderNativeMoments(u84) then 34 else 33
                                elseif not (dispatch3 < 30) then
                                    v8 = table.clone(v7)
                                    dispatch3 = if i7 ~= FlyoutContentSettings.ItemType.Moments then
                                        36
                                    else
                                        31
                                elseif FlyoutContentSettings.itemRequiresWebView(v7, u77) then
                                    break
                                else
                                    dispatch3 = 30
                                end
                            elseif not (dispatch3 < 35) then
                                if not (dispatch3 < 36) then
                                    table.insert(v2, v8)
                                    break
                                end

                                v8.context = v3
                                dispatch3 = 36
                            else
                                v3 = if dispatch3 < 34 then
                                    {
                                        appPage = AppPage.Moments,
                                        destinationType = FlyoutContentSettings.DestinationType.AppPage,
                                    }
                                else
                                    {
                                        appUri = FlyoutContentSettings.MomentsExperienceUri,
                                        destinationType = FlyoutContentSettings.DestinationType.PlaceLaunch,
                                    }
                                dispatch3 = 35
                            end
                        end

                        if dispatchExit2 then
                            break
                        end
                    end

                    dispatch = 38
                end
            end
        end,
        v6
    ))
end