-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ChatLandingScreenWithSwitchNavigator
-- Decompile time: 44.36 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ArgCheck = require(Parent.ArgCheck)
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local RoactNavigation = require(Parent.RoactNavigation)
local FocusBehaviors = require(Parent.FocusBehaviors)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local EnumScreens = require(AppChat.EnumScreens)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatLandingTelemetryState = require(AppChat.Contexts.TelemetryState.ChatLandingTelemetryState)
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local ChatConversationTelemetryState = require(AppChat.Contexts.TelemetryState.ChatConversationTelemetryState)
local ChatDetailsTelemetryLayer = require(AppChat.Telemetry.Layers.ChatDetailsTelemetryLayer)
local ChatDetailsTelemetryState = require(AppChat.Contexts.TelemetryState.ChatDetailsTelemetryState)
local TopBarProvider = require(AppChat.TopBarProvider)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local FFlagAppChatIxpScreenExposure = require(AppChat.Flags.FFlagAppChatIxpScreenExposure)
local FFlagAppChatIxpParallelScreenLayers = require(AppChat.Flags.FFlagAppChatIxpParallelScreenLayers)
local FStringAppChatLandingConversationRowsIxpLayer = require(AppChat.Flags.FStringAppChatLandingConversationRowsIxpLayer)
local FStringAppChatLandingConversationListIxpLayer = require(AppChat.Flags.FStringAppChatLandingConversationListIxpLayer)
local FStringAppChatLandingPerformanceIxpLayer = require(AppChat.Flags.FStringAppChatLandingPerformanceIxpLayer)
local ChatLandingTopBar = require(AppChat.Components.TopBar.ChatLandingTopBar)
local conversationSwitchNavigator = require(AppChat.Navigators.Wide.conversationSwitchNavigator)
local ConversationStackNavigationFocusListener = require(script.Parent.ConversationStackNavigationFocusListener)
local IXPNavigationUtils = require(AppChat.Utils.IXPNavigationUtils)
local resetForSquadLobbyForWideMode = require(AppChat.Utils.resetForSquadLobbyForWideMode)
local ChatSearchBox = require(script.Parent.ChatSearchBox)
local ChatLandingSearchRow = require(AppChat.Components.TopBar.ChatLandingSearchRow)
local FFlagAppChatWideAlwaysVisibleSearchBox = require(AppChat.Flags.FFlagAppChatWideAlwaysVisibleSearchBox)
local FFlagAppChatFixInExpSearchRowLayoutOrder = require(AppChat.Flags.FFlagAppChatFixInExpSearchRowLayoutOrder)
local ChatLandingContainer = require(script.Parent.ChatLandingContainer)
local Logger = require(script.Parent.Logger)
local getCurrentRoute = require(script.Parent.Utils.getCurrentRoute)
local withStyle = UIBlox.Style.withStyle
local Provider = require(AppChat.Contexts.ChatPagePadding.Provider)
local Context = require(AppChat.Contexts.ChatWideModeFocus.Context)
local useGetAndSetRef = require(AppChat.Hooks.useGetAndSetRef)
local useIsChatSearchAllowed = require(AppChat.Hooks.useIsChatSearchAllowed)
local SharedFlags = require(Parent.SharedFlags)
local GetFFlagEnableAppChatInExperience = SharedFlags.GetFFlagEnableAppChatInExperience
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatFoundationHeaderBar = require(AppChat.Flags.FFlagAppChatFoundationHeaderBar)

local function LeftContainerTelemetryProviders(a1)
    -- Line: 58
    -- upvalues: useGetAndSetRef (val), React (val), FFlagAppChatWideAlwaysVisibleSearchBox (val)
    -- upvalues: useIsChatSearchAllowed (val), ChatLandingTelemetryState (val), ChatLandingTelemetryLayer (val)
    -- types: a1: table
    local u3, u4 = useGetAndSetRef({})
    local v1 = {u3}
    local v2 = React.useCallback(
        function() -- Line: 61; upvalues: u3 (val)
            local v1 = u3()
            return {
                chatLandingListCount = v1.chatLandingListCount,
                pendingConversationCount = v1.pendingConversationCount,
                unfilteredConversationCount = v1.unfilteredConversationCount,
                searchSessionId = v1.searchSessionId,
                activeFilters = v1.activeFilters,
            }
        end,
        v1
    )
    local v3 = {u3, u4}
    local v4 = React.useMemo(
        function() -- Line: 71; upvalues: u3 (val), u4 (val)
            return {get = u3, set = u4}
        end,
        v3
    )
    v1 = false

    if FFlagAppChatWideAlwaysVisibleSearchBox then
        v1 = useIsChatSearchAllowed()
    end

    return React.createElement(
        ChatLandingTelemetryState.Provider,
        {value = v4},
        {
            React.createElement(
                ChatLandingTelemetryLayer.Provider,
                {value = v2},
                if not a1.renderChildren then a1.children else a1.renderChildren(v1)
            ),
        }
    )
end

local function RightContainerTelemetryProviders(a1)
    -- Line: 99
    -- upvalues: useGetAndSetRef (val), React (val), ChatDetailsTelemetryState (val), ChatDetailsTelemetryLayer (val)
    -- upvalues: ChatConversationTelemetryState (val), ChatConversationTelemetryLayer (val)
    -- types: a1: table
    local u3, u4 = useGetAndSetRef({})
    local v1 = {u3}
    local v2 = React.useCallback(
        function() -- Line: 102; upvalues: u3 (val)
            local v1 = u3()
            return {
                conversationId = v1.conversationId,
                moderationType = v1.moderationType,
                userPendingStatus = v1.userPendingStatus,
            }
        end,
        v1
    )
    local children = a1.children
    local u14, u15 = useGetAndSetRef({})

    return React.createElement(
        ChatConversationTelemetryState.Provider,
        {
            value = React.useMemo(
                function() -- Line: 127; upvalues: u3 (val), u4 (val)
                    return {get = u3, set = u4}
                end,
                {u3, u4}
            ),
        },
        {
            React.createElement(
                ChatConversationTelemetryLayer.Provider,
                {value = v2},
                (React.createElement(
                    ChatDetailsTelemetryState.Provider,
                    {
                        value = React.useMemo(
                            function() -- Line: 121; upvalues: u14 (val), u15 (val)
                                return {get = u14, set = u15}
                            end,
                            {u14, u15}
                        ),
                    },
                    React.createElement(
                        ChatDetailsTelemetryLayer.Provider,
                        {
                            value = React.useCallback(
                                function() -- Line: 114; upvalues: u14 (val)
                                    local v1 = u14()
                                    return {
                                        participantsCount = v1.participantsCount,
                                        isGroupOwner = v1.isGroupOwner,
                                    }
                                end,
                                {u14, u3}
                            ),
                        },
                        a1.children
                    )
                ))
            ),
        }
    )
end

local FFlagEnablePartyQuickStartButton = require(Parent.SharedFlags).FFlagEnablePartyQuickStartButton
local v1 = Roact.PureComponent:extend("ChatLandingScreenWithSwitchNavigator")
v1.router = conversationSwitchNavigator.router
v1.defaultProps = {}

function v1.init(a1)
    -- Line: 168
    -- upvalues: FFlagAppChatIxpScreenExposure (val), IXPNavigationUtils (val)
    -- upvalues: FFlagAppChatIxpParallelScreenLayers (val), FStringAppChatLandingConversationRowsIxpLayer (val)
    -- upvalues: FStringAppChatLandingConversationListIxpLayer (val), FStringAppChatLandingPerformanceIxpLayer (val)
    -- upvalues: Logger (val), EnumScreens (val), getCurrentRoute (val), FFlagEnablePartyQuickStartButton (val)
    -- upvalues: resetForSquadLobbyForWideMode (val), RoactNavigation (val), GetTopBarStore (val), Roact (val)
    -- upvalues: ReactFocusNavigation (val)
    a1.ixpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, "Party.LandingPage")
    a1.conversationRowsIxpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        if not FFlagAppChatIxpParallelScreenLayers then
            nil
        else
            IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, FStringAppChatLandingConversationRowsIxpLayer)
    a1.conversationListIxpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        if not FFlagAppChatIxpParallelScreenLayers then
            nil
        else
            IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, FStringAppChatLandingConversationListIxpLayer)
    a1.performanceIxpSubscription = if not FFlagAppChatIxpScreenExposure then
        nil
    else
        if not FFlagAppChatIxpParallelScreenLayers then
            nil
        else
            IXPNavigationUtils.registerExposureOnFocus(a1.props.navigation, FStringAppChatLandingPerformanceIxpLayer)

    function a1.navigateToConversation(a1_2) -- Line: 188; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To Conversation: {} from {screen}", a1_2)

        a1.props.navigation.navigate(
            EnumScreens.ChatConversation,
            {conversationId = a1_2}
        )
    end

    function a1.navigateToCreateChat() -- Line: 193; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To CreateNewChat from {screen}")
        a1.props.navigation.navigate(EnumScreens.CreateNewChat)
    end

    function a1.navigateToToast(a1_2) -- Line: 198; upvalues: Logger (upval), a1 (val), EnumScreens (upval)
        Logger:info("Navigate To Toast from {screen}")
        a1.props.navigation.navigate(EnumScreens.RoactChatToast, a1_2)
    end

    function a1.navigateToNotifications() -- Line: 203; upvalues: a1 (val), EnumScreens (upval), Logger (upval)
        local v1 = (a1.props.navigation.getScreenProps(
            "navigateToLuaAppPages",
            {}
        ))[EnumScreens.Notifications]

        if not v1 then
            Logger:warning("Notifications page was not set in navigateToLuaAppPages screenProps")
            return
        end

        Logger:info("Navigate To Notifications from {screen}")
        v1()
    end

    function a1.navigateToPrivacy() -- Line: 214; upvalues: a1 (val), EnumScreens (upval), Logger (upval)
        local v1 = (a1.props.navigation.getScreenProps(
            "navigateToLuaAppPages",
            {}
        ))[EnumScreens.PrivacySettings]

        if not v1 then
            Logger:warning("PrivacySettings page was not set in navigateToLuaAppPages screenProps")
            return
        end

        Logger:info("Navigate To PrivacySettings from {screen}")
        v1()
    end

    function a1.navigateToSquadLobby(a1_2)
        -- Line: 225
        -- upvalues: Logger (upval), getCurrentRoute (upval), a1 (val), EnumScreens (upval)
        -- upvalues: FFlagEnablePartyQuickStartButton (upval), resetForSquadLobbyForWideMode (upval)
        -- upvalues: RoactNavigation (upval)
        Logger:info("Navigate To SquadLobby from {screen}")

        local v1 = getCurrentRoute(a1.props.navigation.state)

        if v1
            and v1.params
            and v1.params.conversationId == a1_2
            and v1.routeName == EnumScreens.ChatConversation then
            a1.props.navigation.navigate(
                EnumScreens.SquadLobby,
                {conversationId = a1_2}
            )
            return
        end

        if FFlagEnablePartyQuickStartButton then
            resetForSquadLobbyForWideMode(a1.props.navigation, a1_2)
            return
        end

        a1.props.navigation.navigate(
            EnumScreens.ChatLanding,
            nil,
            RoactNavigation.StackActions.reset({
                index = 2,
                actions = {
                    RoactNavigation.Actions.navigate({
                        routeName = EnumScreens.ChatConversation,
                        params = {conversationId = a1_2},
                    }),
                    (RoactNavigation.Actions.navigate({routeName = EnumScreens.SquadLobby, params = {conversationId = a1_2}})),
                },
            })
        )
    end

    function a1.setScreenTopBar(a1) -- Line: 262; upvalues: GetTopBarStore (upval), EnumScreens (upval)
        GetTopBarStore(false).setScreenTopBar(EnumScreens.ChatLanding, a1)
    end

    a1.leftContainerRef = Roact.createRef()
    a1.rightContainerRef = Roact.createRef()
    a1.conversationTopBarRef = Roact.createRef()
    a1.conversationPanelRef = Roact.createRef()
    a1.wideModeFocusValue = {
        conversationListRef = a1.leftContainerRef,
        conversationTopBarRef = a1.conversationTopBarRef,
        conversationPanelRef = a1.conversationPanelRef,
    }
    a1.focusNavigationService = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
end

function v1.render(a1)
    -- Line: 278
    -- upvalues: Logger (val), ArgCheck (val), withStyle (val), FFlagAppChatWideAlwaysVisibleSearchBox (val)
    -- upvalues: Roact (val), TopBarProvider (val), EnumScreens (val), ChatLandingSearchRow (val), ChatSearchBox (val)
    -- upvalues: FFlagAppChatFixInExpSearchRowLayoutOrder (val), FFlagAppChatConsoleFocusFixes (val)
    -- upvalues: ChatLandingTopBar (val), Provider (val), ChatLandingContainer (val)
    -- upvalues: LeftContainerTelemetryProviders (val), RightContainerTelemetryProviders (val)
    -- upvalues: conversationSwitchNavigator (val), FFlagAppChatFoundationHeaderBar (val), React (val), Context (val)
    -- upvalues: ConversationStackNavigationFocusListener (val)
    local u16
    Logger:info("{screen} render")

    local u11 = ArgCheck.isNotNil(a1.props.navigation, "navigation in ChatLandingScreenWithSwitchNavigator")

    if not u11 then
        u16 = ""
    else
        u16 = u11.getParam("key", "")

        if not u16 then
            u16 = ""
        end
    end

    local u22 = u11.getScreenProps("showSearchRow", true)
    local u26 = u11.getScreenProps("topBarHeight", 0)
    local u30 = u11.getScreenProps("isInExperience", false)

    return withStyle(function(a1_2)
        -- Line: 286
        -- upvalues: FFlagAppChatWideAlwaysVisibleSearchBox (upval), u30 (val), u22 (val), Roact (upval)
        -- upvalues: TopBarProvider (upval), EnumScreens (upval), ArgCheck (upval), ChatLandingSearchRow (upval)
        -- upvalues: u26 (val), u11 (val), ChatSearchBox (upval), FFlagAppChatFixInExpSearchRowLayoutOrder (upval)
        -- upvalues: FFlagAppChatConsoleFocusFixes (upval), a1 (val), ChatLandingTopBar (upval), Provider (upval)
        -- upvalues: ChatLandingContainer (upval), u16 (val), LeftContainerTelemetryProviders (upval)
        -- upvalues: RightContainerTelemetryProviders (upval), conversationSwitchNavigator (upval)
        -- upvalues: FFlagAppChatFoundationHeaderBar (upval), React (upval), Context (upval)
        -- upvalues: ConversationStackNavigationFocusListener (upval)
        local v1 = {
            LeftContainerProviders = Roact.createElement(
                LeftContainerTelemetryProviders,
                {
                    renderChildren = function(a1_3)
                        -- Line: 287
                        -- upvalues: FFlagAppChatWideAlwaysVisibleSearchBox (upval), u30 (upval), u22 (upval)
                        -- upvalues: Roact (upval), TopBarProvider (upval), EnumScreens (upval), ArgCheck (upval)
                        -- upvalues: ChatLandingSearchRow (upval), u26 (upval), u11 (upval), ChatSearchBox (upval)
                        -- upvalues: FFlagAppChatFixInExpSearchRowLayoutOrder (upval)
                        -- upvalues: FFlagAppChatConsoleFocusFixes (upval), a1 (upval), ChatLandingTopBar (upval)
                        -- upvalues: Provider (upval), a1_2 (val), ChatLandingContainer (upval), u16 (upval)
                        -- types: a1_3: boolean
                        local u4 = FFlagAppChatWideAlwaysVisibleSearchBox

                        if u4 then
                            u4 = not u30

                            if u4 then
                                u4 = a1_3
                            end
                        end

                        local u7 = u22 or u4

                        return {
                            LeftContainer = Roact.createElement(
                                TopBarProvider,
                                {
                                    screenName = EnumScreens.ChatLanding,
                                    render = function(a1_3)
                                        -- Line: 295
                                        -- upvalues: EnumScreens (upval), ArgCheck (upval), u7 (val), u4 (val)
                                        -- upvalues: Roact (upval), ChatLandingSearchRow (upval), u26 (upval)
                                        -- upvalues: u11 (upval), ChatSearchBox (upval)
                                        -- upvalues: FFlagAppChatFixInExpSearchRowLayoutOrder (upval)
                                        -- upvalues: FFlagAppChatConsoleFocusFixes (upval), a1 (upval)
                                        -- upvalues: ChatLandingTopBar (upval), Provider (upval), a1_2 (upval)
                                        -- upvalues: ChatLandingContainer (upval), u16 (upval)
                                        local v1
                                        local v2 = a1_3.getScreenTopBar(EnumScreens.ChatLanding)

                                        ArgCheck.isType(v2, "table", "screenTopBar")

                                        local shouldRenderCenter = v2.shouldRenderCenter or u7
                                        local v3 = nil

                                        if u7 then
                                            if not u4 then
                                                local createElement_2 = Roact.createElement
                                                v1 = {
                                                    height = u26,
                                                    initialText = v2.filterText,
                                                    onFilter = function(a1)
                                                        -- Line: 321
                                                        -- upvalues: a1_3 (val), EnumScreens (upval)
                                                        a1_3.setScreenTopBar(
                                                            EnumScreens.ChatLanding,
                                                            {filterText = a1}
                                                        )
                                                    end,
                                                    layoutOrder = if not FFlagAppChatFixInExpSearchRowLayoutOrder then nil else 0,
                                                }
                                                v3 = createElement_2(ChatSearchBox, v1)
                                            else
                                                v3 = Roact.createElement(
                                                    ChatLandingSearchRow,
                                                    {
                                                        hasExit = false,
                                                        LayoutOrder = 0,
                                                        testId = "ChatInlineSearch",
                                                        reportFocusAsSearchEntry = true,
                                                        height = u26,
                                                        paddingHorizontal = u11.getScreenProps("appChatOuterPadding", 12),
                                                    }
                                                )
                                            end
                                        end

                                        local createElement_3 = Roact.createElement
                                        v1 = {
                                            Size = UDim2.new(0.37, 0, 1, 0),
                                            Position = UDim2.new(0, 0, 0, 0),
                                            BackgroundTransparency = 1,
                                            BorderSizePixel = 0,
                                            SelectionGroup = if not FFlagAppChatConsoleFocusFixes then nil else true,
                                            SelectionBehaviorDown = if not FFlagAppChatConsoleFocusFixes then
                                                nil
                                            else
                                                Enum.SelectionBehavior.Stop,
                                            SelectionBehaviorUp = if not FFlagAppChatConsoleFocusFixes then
                                                nil
                                            else
                                                Enum.SelectionBehavior.Stop,
                                        }
                                        v1[Roact.Ref] = a1.leftContainerRef
                                        local v4 = {
                                            layout = Roact.createElement(
                                                "UIListLayout",
                                                {SortOrder = Enum.SortOrder.LayoutOrder}
                                            ),
                                            leftTopBar = Roact.createElement(
                                                ChatLandingTopBar,
                                                {screenName = EnumScreens.ChatLanding, navigation = u11}
                                            ),
                                            filterBox = v3,
                                        }
                                        local createElement_6 = Roact.createElement
                                        local v5 = {
                                            value = {
                                                left = u11.getScreenProps("appChatOuterPadding", 12),
                                                right = u11.getScreenProps("appChatInnerPadding", 12),
                                            },
                                        }
                                        local v6 = {}
                                        local createElement_7 = Roact.createElement
                                        local v7 = {BorderSizePixel = 0, LayoutOrder = 2}
                                        local new = UDim2.new
                                        local v8 = if not u7 then 0 else u26
                                        v7.Size = new(1, 0, 1, -u11.getScreenProps("topBarHeight", 0) - v8)
                                        v7.BackgroundTransparency = a1_2.Tokens.Color.None.Transparency
                                        v6.ChatLanding = createElement_7(
                                            "Frame",
                                            v7,
                                            {
                                                Roact.createElement(
                                                    ChatLandingContainer,
                                                    {
                                                        isShowingFilterBox = shouldRenderCenter,
                                                        filterText = v2.filterText,
                                                        navigateToConversation = a1.navigateToConversation,
                                                        navigateToCreateChat = a1.navigateToCreateChat,
                                                        navigateToPrivacy = a1.navigateToPrivacy,
                                                        navigateToSquadLobby = a1.navigateToSquadLobby,
                                                        navigateToToast = a1.navigateToToast,
                                                        navigateToAddFriends = a1.props.navigation.getScreenProps(
                                                            "navigateToAddFriends",
                                                            {}
                                                        ),
                                                        key = "ChatLanding" .. u16,
                                                    }
                                                ),
                                            }
                                        )
                                        v4.content = createElement_6(Provider, v5, v6)

                                        return createElement_3("Frame", v1, v4)
                                    end,
                                }
                            ),
                        }
                    end,
                }
            ),
            Border = Roact.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    BackgroundColor3 = a1_2.Theme.Divider.Color,
                    BackgroundTransparency = a1_2.Theme.Divider.Transparency,
                    Position = UDim2.new(0.37, 0, 0, 0),
                    Size = UDim2.new(0, 1, 1, 0),
                }
            ),
        }
        local createElement_3 = Roact.createElement
        local v2 = {}
        local createElement_4 = Roact.createElement
        local v3 = {
            Size = UDim2.new(0.63, -1, 1, 0),
            Position = UDim2.new(0.37, 1, 0, 0),
            ClipsDescendants = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
        }
        v3[Roact.Ref] = a1.rightContainerRef
        v3.SelectionGroup = if not FFlagAppChatConsoleFocusFixes then nil else true
        v3.SelectionBehaviorDown = if not FFlagAppChatConsoleFocusFixes then
            nil
        else
            Enum.SelectionBehavior.Stop
        v3.SelectionBehaviorUp = if not FFlagAppChatConsoleFocusFixes then
            nil
        else
            Enum.SelectionBehavior.Stop
        local v4 = {}
        local createElement_5 = Roact.createElement
        local v5 = {
            value = {
                left = u11.getScreenProps("appChatInnerPadding", 12),
                right = u11.getScreenProps("appChatOuterPadding", 12),
            },
        }
        local v6 = {}
        local createElement_6 = Roact.createElement
        local v7 = {
            navigation = u11,
            screenProps = if not FFlagAppChatFoundationHeaderBar then nil else a1.props.screenProps,
        }
        v6.ConversationSwitchNavigator = createElement_6(conversationSwitchNavigator, v7)
        v4.Content = createElement_5(Provider, v5, v6)
        v2.RightContainer = createElement_4("Frame", v3, v4)
        v1.RightContainerProviders = createElement_3(
            RightContainerTelemetryProviders,
            {},
            v2
        )

        return React.createElement(
            Context.Provider,
            {value = a1.wideModeFocusValue},
            {
                FocusListener = Roact.createElement(
                    ConversationStackNavigationFocusListener,
                    {
                        navigation = u11,
                        leftContainerRef = a1.leftContainerRef,
                        rightContainerRef = a1.rightContainerRef,
                        conversationTopBarRef = a1.conversationTopBarRef,
                        conversationPanelRef = a1.conversationPanelRef,
                    },
                    v1
                ),
            }
        )
    end)
end

function v1.didMount(a1)
    -- Line: 447
    -- upvalues: Logger (val), GetFFlagEnableAppChatInExperience (val), SharedFlags (val), UniversalAppPolicy (val)
    -- upvalues: FocusBehaviors (val)
    Logger:info("{screen} mounted")

    local navigation = a1.props.navigation
    local v1 = navigation.getScreenProps("navigateToRootStack", nil)
    local v2 = navigation.getScreenProps("isInExperience", false)
    local v3 = GetFFlagEnableAppChatInExperience() and v2
    local v4 = navigation.getScreenProps("appChatInnerPadding", 12)

    if SharedFlags.FFlagEnableHeaderBarButtonsUpdate then
        v4 = v4 - navigation.getScreenProps("topBarUtilityIconSideMargin", 0)
    end

    a1.setScreenTopBar({
        shouldRenderCenter = false,
        filterText = "",
        backButtonEnabled = false,
        isRoot = true,
        isTitleLeftAligned = true,
        shouldBoldHeader = true,
        headerText = if not UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() then
            {raw = "Feature.Squads.Label.Party", shouldLocalize = true}
        else
            {raw = "CommonUI.Features.Label.Chat", shouldLocalize = true},
        closeButtonEnabled = v3 and not not v1,
        leftPaddingOverride = navigation.getScreenProps("appChatOuterPadding", 12),
        rightPaddingOverride = v4,
    })

    if a1.focusNavigationService then
        a1.focusNavigationService:registerFocusBehavior(a1.leftContainerRef.current, (FocusBehaviors.mostRecent()))
        a1.focusNavigationService:registerFocusBehavior(a1.rightContainerRef.current, (FocusBehaviors.mostRecent()))
    end
end

function v1.willUnmount(a1) -- Line: 492
    if a1.ixpSubscription then
        a1.ixpSubscription.remove()
    end

    if a1.conversationRowsIxpSubscription then
        a1.conversationRowsIxpSubscription.remove()
    end

    if a1.conversationListIxpSubscription then
        a1.conversationListIxpSubscription.remove()
    end

    if a1.performanceIxpSubscription then
        a1.performanceIxpSubscription.remove()
    end

    a1.focusNavigationService:teardown()
end

return v1