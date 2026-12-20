-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.TopBar.ChatLandingTopBar
-- Decompile time: 32.01 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Constants = require(AppChat.Constants)
local EnumScreens = require(AppChat.EnumScreens)
local ChatTopBarBase = require(script.Parent.ChatTopBarBase)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local SearchTopBar = require(AppChat.Components.ChatLanding.SearchTopBar)
local ChatLandingSearchRow = require(script.Parent.ChatLandingSearchRow)
local useChatLandingSearchFade = require(script.Parent.useChatLandingSearchFade)
local getScrollAwayHeaderPosition = require(script.Parent.getScrollAwayHeaderPosition)
local SnoozeToastNotificationsButton = require(AppChat.Components.ChatLanding.SnoozeToastNotificationsButton)
local useChatLandingVisibility = require(AppChat.Hooks.useChatLandingVisibility)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatLandingTelemetryEvents = require(AppChat.Components.ChatLanding.ChatLandingTelemetryEvents)
local StreamNotificationsBellIcon = require(Parent.StreamNotifications).StreamNotificationsBellIcon
local useDisplayOrderAboveFriendsChat = require(AppChat.App.useDisplayOrderAboveFriendsChat)
local IconButton = UIBlox.App.Button.IconButton
local Images = UIBlox.App.ImageSet.Images
local DomLocators = require(AppChat.Utils.DomLocators)
local SharedFlags = require(Parent.SharedFlags)
local GetFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FFlagAppChatFoundationSearchInput = require(AppChat.Flags.FFlagAppChatFoundationSearchInput)
local FFlagAppChatWideAlwaysVisibleSearchBox = require(AppChat.Flags.FFlagAppChatWideAlwaysVisibleSearchBox)
local FFlagAppChatSearchFadeMotion = require(AppChat.Flags.FFlagAppChatSearchFadeMotion)
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagEnableHeaderBarButtonsUpdate = SharedFlags.FFlagEnableHeaderBarButtonsUpdate
local FFlagStreamNotificationBellEntryPoint = SharedFlags.FFlagStreamNotificationBellEntryPoint
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local FFlagAppChatLandingNotifBtnTelemetry = require(AppChat.Flags.FFlagAppChatLandingNotifBtnTelemetry)
local ThemeBackground = require(Parent.ThemeBackground)
local FlyoutLeftHeader = require(Parent.FlyoutSidePanel).Components.FlyoutLeftHeader
local FlyoutSidePanelIXP = (require(Parent.SharedExperimentDefinition)).FlyoutSidePanelIXP

local function SearchTopBarWrapper()
    -- Line: 66
    -- upvalues: GetTopBarStore (val), EnumScreens (val), useLocalization (val), React (val), SearchTopBar (val)
    local v1 = GetTopBarStore(false)
    local setScreenTopBar = v1.setScreenTopBar
    local u9 = v1.getScreenTopBar(EnumScreens.ChatLanding)(false)
    local v2 = useLocalization({searchPlaceholderText = "Feature.Chat.Label.SearchWord", cancelText = "Feature.Chat.Action.Cancel"})

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            filterBox = React.createElement(
                SearchTopBar,
                {
                    initialInputText = u9.filterText,
                    cancelText = v2.cancelText,
                    searchPlaceholderText = v2.searchPlaceholderText,
                    captureFocusOnMount = u9.shouldAutoFocusCenter,
                    onSelectCallback = React.useCallback(
                        function() -- Line: 76; upvalues: u9 (val)
                            local closeInputBar = u9.closeInputBar

                            if closeInputBar then
                                closeInputBar()
                            end
                        end,
                        {u9.closeInputBar}
                    ),
                    resetOnMount = React.useCallback(
                        function() -- Line: 83; upvalues: setScreenTopBar (val), EnumScreens (upval)
                            setScreenTopBar(
                                EnumScreens.ChatLanding,
                                {shouldAutoFocusCenter = false}
                            )
                        end,
                        {setScreenTopBar}
                    ),
                    cancelCallback = React.useCallback(
                        function() -- Line: 89; upvalues: setScreenTopBar (val), EnumScreens (upval)
                            setScreenTopBar(
                                EnumScreens.ChatLanding,
                                {shouldRenderCenter = false, filterText = ""}
                            )
                        end,
                        {setScreenTopBar}
                    ),
                    textChangedCallback = React.useCallback(
                        function(a1) -- Line: 96; upvalues: setScreenTopBar (val), EnumScreens (upval)
                            setScreenTopBar(
                                EnumScreens.ChatLanding,
                                {filterText = a1}
                            )
                        end,
                        {setScreenTopBar}
                    ),
                }
            ),
        }
    )
end

local function u145() -- Line: 120; upvalues: React (val), SearchTopBarWrapper (val)
    return React.createElement(SearchTopBarWrapper)
end

local function withLocator(a1, a2, a3, a4)
    -- Line: 128
    -- upvalues: React (val), Foundation (val), DomLocators (val)
    -- types: a1: string, a2: string, a3: number?
    return React.createElement(
        Foundation.View,
        {
            tag = "row align-y-center size-0-full auto-x",
            LayoutOrder = a3,
            testId = DomLocators.chatLandingTopBarIconButton(a2),
        },
        {[a1] = a4}
    )
end

return function(a1)
    -- Line: 145
    -- upvalues: Constants (val), GetTopBarStore (val), useSignalState (val), useChatLandingVisibility (val)
    -- upvalues: useTelemetry (val), ChatLandingTelemetryLayer (val), FFlagKeepSideSheetOpenBesideMenu (val)
    -- upvalues: useDisplayOrderAboveFriendsChat (val), FFlagAppChatSearchFadeMotion (val)
    -- upvalues: useChatLandingSearchFade (val), ThemeBackground (val), useLocalization (val), React (val)
    -- upvalues: ChatLandingSearchRow (val), FFlagAppChatFoundationSearchInput (val), u145 (val), EnumScreens (val)
    -- upvalues: ChatLandingTelemetryEvents (val), FlyoutLeftHeader (val), FlyoutSidePanelIXP (val)
    -- upvalues: FFlagAppChatWideAlwaysVisibleSearchBox (val), FFlagEnableHeaderBarButtonsUpdate (val), Foundation (val)
    -- upvalues: FFlagDebugAppChatEnableDomLocators (val), DomLocators (val), StreamNotificationsBellIcon (val)
    -- upvalues: FFlagStreamNotificationBellEntryPoint (val), AppPage (val), FFlagAppChatLandingNotifBtnTelemetry (val)
    -- upvalues: SnoozeToastNotificationsButton (val), IconButton (val), Images (val), GetFFlagIsSquadEnabled (val)
    -- upvalues: withLocator (val), FFlagAppIaScrollAway (val), getScrollAwayHeaderPosition (val), ChatTopBarBase (val)
    -- types: a1: table
    local headerText
    local screenName = a1.screenName
    local navigation = a1.navigation
    local v1 = navigation.getScreenProps("isInExperience", false)
    local u10 = navigation.getScreenProps("wideMode", false)
    local IconButtonWidth = Constants:GetIconButtonWidth(u10)
    local v2 = GetTopBarStore(false)
    local setScreenTopBar = v2.setScreenTopBar
    local v3 = useSignalState((v2.getScreenTopBar(screenName)))
    local v4 = useChatLandingVisibility()
    local u31 = useTelemetry(ChatLandingTelemetryLayer.Context)
    local u35 = if not FFlagKeepSideSheetOpenBesideMenu then nil else useDisplayOrderAboveFriendsChat()
    local shouldRenderCenter = v3.shouldRenderCenter
    local v5 = if not FFlagAppChatSearchFadeMotion then
        nil
    else
        useChatLandingSearchFade(shouldRenderCenter == true)
    local v6 = if not FFlagAppChatSearchFadeMotion then nil else ThemeBackground.useThemeBackground()
    local rightHidden = v3.rightHidden
    local headerText_2 = v3.headerText or {raw = "", shouldLocalize = false}
    local v7 = useLocalization({headerText = headerText_2.shouldLocalize and headerText_2.raw or nil})

    if not headerText_2.shouldLocalize then
        headerText = headerText_2.raw

        if not headerText then
            headerText = ""
        end
    else
        headerText = v7.headerText

        if not headerText then
            headerText = headerText_2.raw

            if not headerText then
                headerText = ""
            end
        end
    end

    local v8 = {u10}
    local v9 = React.useCallback(
        function() -- Line: 180; upvalues: React (upval), ChatLandingSearchRow (upval), u10 (val)
            return React.createElement(
                ChatLandingSearchRow,
                {exitVariant = if not u10 then "Chevron" else "Cancel"}
            )
        end,
        v8
    )
    local v10 = {u31, setScreenTopBar}
    local u129 = React.useCallback(
        function()
            -- Line: 190
            -- upvalues: setScreenTopBar (val), EnumScreens (upval), u31 (val), ChatLandingTelemetryEvents (upval)
            setScreenTopBar(
                EnumScreens.ChatLanding,
                {shouldRenderCenter = true, shouldAutoFocusCenter = true, isSecondary = true}
            )

            u31.emit(
                ChatLandingTelemetryEvents.ChatLandingSearchBtnClicked,
                {}
            )
        end,
        v10
    )
    local v11 = {u31, navigation}
    local u146 = React.useCallback(
        function()
            -- Line: 199
            -- upvalues: navigation (val), EnumScreens (upval), u31 (val), ChatLandingTelemetryEvents (upval)
            navigation.navigate(EnumScreens.CreateNewChat)

            u31.emit(
                ChatLandingTelemetryEvents.ChatLandingComposeBtnClicked,
                {}
            )
        end,
        v11
    )
    local v12 = {u31}
    local u152 = React.useCallback(
        function() -- Line: 204; upvalues: u31 (val), ChatLandingTelemetryEvents (upval)
            u31.emit(
                ChatLandingTelemetryEvents.ChatLandingNotifBtnClicked,
                {}
            )
        end,
        v12
    )
    local v13 = {headerText}
    v11 = React.useCallback(
        function()
            -- Line: 208
            -- upvalues: React (upval), FlyoutLeftHeader (upval), headerText (val), FlyoutSidePanelIXP (upval)
            return React.createElement(
                FlyoutLeftHeader,
                {
                    titleText = headerText,
                    isFlyoutEntrypointEnabled = FlyoutSidePanelIXP.isFlyoutSidePanelEnabled(),
                    isAlternateEntryPointEnabled = FlyoutSidePanelIXP.isAlternateEntryPointEnabled(),
                }
            )
        end,
        v13
    )
    local topBarShowSearch = v4.topBarShowSearch

    if FFlagAppChatWideAlwaysVisibleSearchBox and u10 then
        topBarShowSearch = false
    end

    local topBarShowCreateChatGroup = v4.topBarShowCreateChatGroup
    local topBarShowNotifications = v4.topBarShowNotifications
    local topBarShowSnoozeNotifications = v4.topBarShowSnoozeNotifications
    local notificationCount = v4.notificationCount
    local v14 = {
        IconButtonWidth,
        notificationCount,
        u146,
        u129,
        if not FFlagAppChatLandingNotifBtnTelemetry then false else u152,
        rightHidden,
        topBarShowCreateChatGroup,
        topBarShowNotifications,
        topBarShowSearch,
        topBarShowSnoozeNotifications,
        u10,
        u35,
    }
    local v15 = React.useCallback(
        function()
            -- Line: 227
            -- upvalues: rightHidden (val), FFlagEnableHeaderBarButtonsUpdate (upval), React (upval), Foundation (upval)
            -- upvalues: topBarShowSearch (ref), FFlagDebugAppChatEnableDomLocators (upval), DomLocators (upval)
            -- upvalues: u129 (val), topBarShowCreateChatGroup (val), u146 (val), topBarShowNotifications (val)
            -- upvalues: StreamNotificationsBellIcon (upval), notificationCount (val)
            -- upvalues: FFlagStreamNotificationBellEntryPoint (upval), AppPage (upval)
            -- upvalues: FFlagAppChatLandingNotifBtnTelemetry (upval), u152 (val), u35 (val)
            -- upvalues: topBarShowSnoozeNotifications (val), SnoozeToastNotificationsButton (upval)
            -- upvalues: IconButtonWidth (val), IconButton (upval), Images (upval), GetFFlagIsSquadEnabled (upval)
            -- upvalues: u10 (val), withLocator (upval)
            local v1, v2, v3, v4

            if rightHidden then
                return nil
            end

            if FFlagEnableHeaderBarButtonsUpdate then
                local createElement = React.createElement
                local View = Foundation.View
                v3 = {
                    filter = if not topBarShowSearch then
                        nil
                    else
                        React.createElement(
                            Foundation.IconButton,
                            {
                                isCircular = true,
                                LayoutOrder = 1,
                                size = Foundation.Enums.InputSize.Medium,
                                icon = Foundation.Enums.IconName.MagnifyingGlass,
                                testId = if not FFlagDebugAppChatEnableDomLocators then
                                    nil
                                else
                                    DomLocators.chatLandingTopBarIconButton("search"),
                                onActivated = u129,
                            }
                        ),
                }
                v3.createNewChat = if not topBarShowCreateChatGroup then
                    nil
                else
                    React.createElement(
                        Foundation.IconButton,
                        {
                            isCircular = true,
                            LayoutOrder = 2,
                            size = Foundation.Enums.InputSize.Medium,
                            icon = Foundation.Enums.IconName.PencilSquare,
                            testId = if not FFlagDebugAppChatEnableDomLocators then
                                nil
                            else
                                DomLocators.chatLandingTopBarIconButton("createChat"),
                            onActivated = u146,
                        }
                    )

                if not topBarShowNotifications then
                    v4 = nil
                else
                    local createElement_4 = React.createElement
                    local v5 = {
                        layoutOrder = 3,
                        notificationCount = notificationCount,
                        entryPoint = if not FFlagStreamNotificationBellEntryPoint then nil else AppPage.Chat,
                        onActivated = if not FFlagAppChatLandingNotifBtnTelemetry then nil else u152,
                        testId = if not FFlagDebugAppChatEnableDomLocators then
                            nil
                        else
                            DomLocators.chatLandingTopBarIconButton("notifications"),
                        displayOrder = u35,
                    }
                    v4 = createElement_4(StreamNotificationsBellIcon, v5)
                end

                v3.notifications = v4
                v3.snoozeChatNotifications = if not topBarShowSnoozeNotifications then
                    nil
                else
                    React.createElement(
                        SnoozeToastNotificationsButton,
                        {layoutOrder = 4, size = UDim2.new(0, IconButtonWidth, 1, 0)}
                    )

                return createElement(
                    View,
                    {tag = "row align-x-right align-y-center gap-xsmall auto-xy"},
                    v3
                )
            end

            local v6 = if not topBarShowSearch then
                nil
            else
                React.createElement(
                    IconButton,
                    {
                        layoutOrder = 1,
                        size = UDim2.new(0, IconButtonWidth, 1, 0),
                        icon = Images["icons/common/search"],
                        onActivated = u129,
                    }
                )

            if not topBarShowCreateChatGroup then
                v1 = nil
            else
                local createElement_7 = React.createElement
                v3 = {layoutOrder = 2, size = UDim2.new(0, IconButtonWidth, 1, 0)}
                v4 = if not GetFFlagIsSquadEnabled() then
                    Images["icons/actions/compose"]
                else
                    Images["icons/common/plus"]
                v3.icon = v4
                v3.onActivated = u146
                v1 = createElement_7(IconButton, v3)
            end

            if not topBarShowNotifications then
                v2 = nil
            else
                local createElement_8 = React.createElement
                v4 = {
                    layoutOrder = 3,
                    notificationCount = notificationCount,
                    compactWidth = not u10,
                    entryPoint = if not FFlagStreamNotificationBellEntryPoint then nil else AppPage.Chat,
                    onActivated = if not FFlagAppChatLandingNotifBtnTelemetry then nil else u152,
                    displayOrder = u35,
                }
                v2 = createElement_8(StreamNotificationsBellIcon, v4)
            end

            v3 = FFlagDebugAppChatEnableDomLocators
            local createElement_9 = React.createElement
            local Fragment = React.Fragment
            local v7 = {filter = if not v3 then v6 else nil}
            v7.filterLocator = if not v6 then
                nil
            else
                if not v3 then nil else withLocator("filter", "search", 1, v6)
            v7.createNewChat = if not v3 then v1 else nil
            v7.createNewChatLocator = if not v1 then
                nil
            else
                if not v3 then nil else withLocator("createNewChat", "createChat", 2, v1)
            v7.notifications = if not v3 then v2 else nil
            v7.notificationsLocator = if not v2 then
                nil
            else
                if not v3 then nil else withLocator("notifications", "notifications", nil, v2)
            v7.snoozeChatNotifications = if not topBarShowSnoozeNotifications then
                nil
            else
                React.createElement(
                    SnoozeToastNotificationsButton,
                    {layoutOrder = 4, size = UDim2.new(0, IconButtonWidth, 1, 0)}
                )

            return createElement_9(Fragment, nil, v7)
        end,
        v14
    )
    local v16 = FlyoutSidePanelIXP.isFlyoutSidePanelEnabled() and not v1

    if FFlagAppChatSearchFadeMotion and v5 and FFlagAppChatFoundationSearchInput and not u10 then
        local fadeProgress = v5.fadeProgress
        local v17 = navigation.getScreenProps("topBarHeight", 0)
        local v18 = false

        if v6 == nil then
            v18 = FFlagAppIaScrollAway and not v1
        end

        local createElement = React.createElement
        local View = Foundation.View
        local v19 = {LayoutOrder = -1, Size = UDim2.new(1, 0, 0, v17)}
        v19.ZIndex = if not FFlagAppIaScrollAway then nil else 2
        local v20 = {
            Background = if not v18 then
                nil
            else
                React.createElement(
                    Foundation.View,
                    {
                        tag = "size-full bg-surface-0",
                        testId = "ChatLandingTopBar.Background",
                        ZIndex = 0,
                        Position = getScrollAwayHeaderPosition(v17, v1),
                    }
                ),
            DefaultBar = React.createElement(
                Foundation.View,
                {
                    tag = "size-full",
                    testId = "ChatLandingTopBar.DefaultBar",
                    GroupTransparency = fadeProgress,
                    Visible = fadeProgress:map(function(a1) -- Line: 383; types: a1: number
                        return a1 < 1
                    end),
                },
                {
                    TopBar = React.createElement(
                        ChatTopBarBase,
                        {
                            screenName = screenName,
                            navigation = navigation,
                            renderRight = if not v5.isDefaultLayerRendered then nil else v15,
                            renderLeft = if not v16 then nil else v11,
                            hideTitle = v16,
                        }
                    ),
                }
            ),
        }
        v20.SearchBar = if not v5.isSearchLayerRendered then
            nil
        else
            React.createElement(
                Foundation.View,
                {
                    tag = "size-full",
                    testId = "ChatLandingTopBar.SearchBar",
                    ZIndex = 2,
                    GroupTransparency = fadeProgress:map(function(a1) -- Line: 400; types: a1: number
                        return 1 - a1
                    end),
                    Visible = if not shouldRenderCenter then
                        fadeProgress:map(function(a1) -- Line: 406; types: a1: number
                            return a1 > 0
                        end)
                    else
                        true,
                    ref = v5.searchLayerRef,
                },
                {
                    TopBar = React.createElement(
                        ChatTopBarBase,
                        {screenName = screenName, navigation = navigation, renderCenter = v9}
                    ),
                }
            )

        return (createElement(View, v19, v20))
    end

    return (React.createElement(
        ChatTopBarBase,
        {
            screenName = screenName,
            navigation = navigation,
            renderRight = if not shouldRenderCenter then v15 else nil,
            renderCenter = if not shouldRenderCenter then
                nil
            else
                if not FFlagAppChatFoundationSearchInput then u145 else v9,
            renderLeft = if not v16 then nil else v11,
            hideTitle = v16,
        }
    ))
end