-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Navigators.Compact.chatLandingWithDialogsNavigator
-- Decompile time: 35.30 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local RoactNavigation = require(Parent.RoactNavigation)
local EnumScreens = require(AppChat.EnumScreens)
local SharedFlags = require(Parent.SharedFlags)
local AppNavBar = require(Parent.AppNavBar)
local memoize = require(Parent.AppCommonLib).memoize
local ChatDetails = AppChat.Components.ChatDetails
local GenericDialogType = require(ChatDetails.Dialogs.GenericDialogType)
local EditChatGroupNameDialogScreen = require(ChatDetails.EditChatGroupNameDialog.EditChatGroupNameDialogScreen)
local LeaveGroupDialogScreen = require(ChatDetails.LeaveGroupDialog.LeaveGroupDialogScreen)
local ParticipantDialogScreenDeprecated = require(ChatDetails.ParticipantDialog.ParticipantDialogScreenDeprecated)
local RemoveUserDialogScreen = require(ChatDetails.RemoveUserDialog.RemoveUserDialogScreen)
local AbuseReportScreen = require(AppChat.Components.ChatAbuseReport.AbuseReportScreen)
local MessageContextMenuScreen = require(AppChat.Components.ChatConversation.MessageInteraction.MessageContextMenuScreen)
local SquadVoiceChangerOverlay = require(Parent.Squads.SquadVoiceChangerOverlay)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatLandingTelemetryState = require(AppChat.Contexts.TelemetryState.ChatLandingTelemetryState)
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local ChatConversationTelemetryState = require(AppChat.Contexts.TelemetryState.ChatConversationTelemetryState)
local useGetAndSetRef = require(AppChat.Hooks.useGetAndSetRef)
local TrustedFriendsUpsellScreen = require(AppChat.Components.TrustedFriendsUpsell.TrustedFriendsUpsellScreen)
local GroupOSADialogScreen = require(AppChat.Components.OSA.GroupOSADialogScreen)
local ChatConversation = AppChat.Components.ChatConversation
local CreateUnfilteredChatPartialModalScreen = require(ChatConversation.PartialModal.CreateUnfilteredChatPartialModalScreen)
local LearnMorePartialModalScreen = require(ChatConversation.PartialModal.LearnMorePartialModalScreen)
local ConversationOverlayScreen = require(ChatConversation.PartialModal.ConversationOverlayScreen)
local makeDialogScreenTelemetryWrapper = require(AppChat.Navigators.makeDialogScreenTelemetryWrapper)
local configureTopBarWithNavigationOptions = require(AppChat.configureTopBarWithNavigationOptions)
local getChatLandingStackNavigator = require(script.Parent.getChatLandingStackNavigator)
local SquadVoiceAbuseReportScreen = require(Parent.Squads.SquadVoiceAbuseReportScreen)
local SystemMenuTopBar = require(AppChat.Components.TopBar.SystemMenuTopBar)
local ChatConversationTopBar = require(AppChat.Components.TopBar.ChatConversationTopBar)
local ChatLandingTopBar = require(AppChat.Components.TopBar.ChatLandingTopBar)
local ChatTopBarBase = require(AppChat.Components.TopBar.ChatTopBarBase)
local SquadAddFriendsIconButton = require(AppChat.Components.Squads.SquadAddFriendsIconButton)
local Provider = require(AppChat.Contexts.ChatPagePadding.Provider)
local ChatDetailsTelemetryLayer = require(AppChat.Telemetry.Layers.ChatDetailsTelemetryLayer)
local ChatDetailsTelemetryState = require(AppChat.Contexts.TelemetryState.ChatDetailsTelemetryState)
local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local BlockingModal = (require(Parent.SocialBlockingModal)).BlockingModal
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local GetFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagAppIaScrollAwayFixSocial = SharedFlags.FFlagAppIaScrollAwayFixSocial
local FFlagEnablePartyVoiceChangersInLua = SharedFlags.FFlagEnablePartyVoiceChangersInLua
local FFlagAppChatDisableAbsorbInputSelectable = require(AppChat.Flags.FFlagAppChatDisableAbsorbInputSelectable)
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local function AppChatNavigatorTelemetryProviders(a1)
    -- Line: 67
    -- upvalues: useGetAndSetRef (val), React (val), ChatDetailsTelemetryState (val), ChatDetailsTelemetryLayer (val)
    -- upvalues: ChatLandingTelemetryState (val), ChatLandingTelemetryLayer (val), ChatConversationTelemetryState (val)
    -- upvalues: ChatConversationTelemetryLayer (val)
    -- types: a1: table
    local u3, u4 = useGetAndSetRef({})
    local v1 = {u3}
    local v2 = React.useCallback(
        function() -- Line: 70; upvalues: u3 (val)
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
    local u13, u14 = useGetAndSetRef({})
    local v3 = {u13}
    local v4 = React.useCallback(
        function() -- Line: 82; upvalues: u13 (val)
            local v1 = u13()
            return {
                conversationId = v1.conversationId,
                moderationType = v1.moderationType,
                userPendingStatus = v1.userPendingStatus,
            }
        end,
        v3
    )
    local children = a1.children
    local u24, u25 = useGetAndSetRef({})

    return React.createElement(
        ChatLandingTelemetryState.Provider,
        {
            value = React.useMemo(
                function() -- Line: 107; upvalues: u3 (val), u4 (val)
                    return {get = u3, set = u4}
                end,
                {u3, u4}
            ),
        },
        {
            React.createElement(
                ChatLandingTelemetryLayer.Provider,
                {value = v2},
                {
                    React.createElement(
                        ChatConversationTelemetryState.Provider,
                        {
                            value = React.useMemo(
                                function() -- Line: 113; upvalues: u13 (val), u14 (val)
                                    return {get = u13, set = u14}
                                end,
                                {u13, u14}
                            ),
                        },
                        {
                            React.createElement(
                                ChatConversationTelemetryLayer.Provider,
                                {value = v4},
                                (React.createElement(
                                    ChatDetailsTelemetryState.Provider,
                                    {
                                        value = React.useMemo(
                                            function() -- Line: 101; upvalues: u24 (val), u25 (val)
                                                return {get = u24, set = u25}
                                            end,
                                            {u24, u25}
                                        ),
                                    },
                                    React.createElement(
                                        ChatDetailsTelemetryLayer.Provider,
                                        {
                                            value = React.useCallback(
                                                function() -- Line: 94; upvalues: u24 (val)
                                                    local v1 = u24()
                                                    return {participantsCount = v1.participantsCount, isGroupOwner = v1.isGroupOwner}
                                                end,
                                                {u24, u13}
                                            ),
                                        },
                                        a1.children
                                    )
                                ))
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

local u205 = Roact.Component:extend("ChatLandingStackNavigatorConnector")
u205.router = getChatLandingStackNavigator(UserGameSettings.ReducedMotion).router

function u205.init(a1)
    -- Line: 150
    -- upvalues: UserGameSettings (val), memoize (val), getChatLandingStackNavigator (val), u205 (val)
    a1.state = {shouldReduceMotion = UserGameSettings.ReducedMotion}
    a1.getNavigator = memoize(function(a1) -- Line: 155; upvalues: getChatLandingStackNavigator (upval), u205 (upval)
        local v1 = getChatLandingStackNavigator(a1)
        u205.router = v1.router

        return v1
    end)

    function a1.updateSettings() -- Line: 162; upvalues: a1 (val), UserGameSettings (upval)
        a1:setState({shouldReduceMotion = UserGameSettings.ReducedMotion})
    end

    a1.reducedMotionConnection = (UserGameSettings:GetPropertyChangedSignal("ReducedMotion")):Connect(a1.updateSettings)
end

function u205.willUnmount(a1) -- Line: 171
    if a1.reducedMotionConnection then
        a1.reducedMotionConnection:Disconnect()
    end
end

local function getActiveRouteName(a1) -- Line: 177
    local state = a1 and a1.state

    if state and state.routes and state.index then
        local v1 = state.routes[state.index]

        if not v1 then
            return nil
        end

        if v1.routes and v1.index then
            local v2 = v1.routes[v1.index]
            return v2 and v2.routeName or v1.routeName
        end

        return v1.routeName
    end

    return nil
end

function u205.render(a1)
    -- Line: 194
    -- upvalues: FFlagAppIaScrollAway (val), AppNavBar (val), FFlagAppIaScrollAwayFixSocial (val), RoactNavigation (val)
    -- upvalues: FFlagAppChatPerfTracking (val), AppChatPerfTracker (val), EnumScreens (val), Roact (val)
    -- upvalues: SystemMenuTopBar (val), ChatConversationTopBar (val), ChatLandingTopBar (val), ChatTopBarBase (val)
    -- upvalues: React (val), SquadAddFriendsIconButton (val), configureTopBarWithNavigationOptions (val)
    -- upvalues: AppChatNavigatorTelemetryProviders (val), Provider (val), FFlagAppChatConsoleFocusFixes (val)
    local routeName, v1, v2
    local v3 = if not FFlagAppIaScrollAway then
        nil
    else
        a1.props.navigation.getScreenProps("isInExperience", false)
    local v4 = FFlagAppIaScrollAway and not v3 and AppNavBar.getScrollAwayEnabled()

    if FFlagAppIaScrollAwayFixSocial then
        v1 = RoactNavigation.getActiveChildNavigationOptions(a1.props.navigation)
        v4 = v4 and v1.tabBarVisible
    end

    v1 = nil

    if FFlagAppChatPerfTracking then
        AppChatPerfTracker.start(AppChatPerfTracker.Events.TopBarRenderInterval)
    end

    local navigation = a1.props.navigation
    local state = navigation and navigation.state

    if not state or not state.routes then
        routeName = nil
    elseif state.index then
        local v5 = state.routes[state.index]

        if not v5 then
            routeName = nil
        elseif not v5.routes or not v5.index then
            routeName = v5.routeName
        else
            v2 = v5.routes[v5.index]
            routeName = v2 and v2.routeName or v5.routeName
        end
    else
        routeName = nil
    end

    if routeName == EnumScreens.CreateNewChat or routeName == EnumScreens.EditChatMembers then
        v1 = Roact.createElement(
            SystemMenuTopBar,
            {screenName = routeName, navigation = a1.props.navigation}
        )
    elseif routeName == EnumScreens.ChatConversation then
        v1 = Roact.createElement(
            ChatConversationTopBar,
            {
                screenName = EnumScreens.ChatConversation,
                navigation = a1.props.navigation,
            }
        )
    elseif routeName == EnumScreens.ChatLanding then
        v1 = Roact.createElement(
            ChatLandingTopBar,
            {screenName = EnumScreens.ChatLanding, navigation = a1.props.navigation}
        )
    elseif routeName == EnumScreens.ChatDetails then
        v1 = Roact.createElement(
            ChatTopBarBase,
            {screenName = EnumScreens.ChatDetails, navigation = a1.props.navigation}
        )
    elseif routeName == EnumScreens.SquadLobby then
        v1 = Roact.createElement(
            ChatTopBarBase,
            {
                screenName = EnumScreens.SquadLobby,
                navigation = a1.props.navigation,
                renderRight = function() -- Line: 233; upvalues: React (upval), SquadAddFriendsIconButton (upval), a1 (val)
                    return React.createElement(
                        SquadAddFriendsIconButton,
                        {navigation = a1.props.navigation}
                    )
                end,
            }
        )
    elseif routeName == EnumScreens.SquadInviteFriends then
        v1 = Roact.createElement(
            ChatTopBarBase,
            {
                screenName = EnumScreens.SquadInviteFriends,
                navigation = a1.props.navigation,
            }
        )
    elseif routeName == EnumScreens.QuickStartSquadInviteFriends then
        v1 = Roact.createElement(
            ChatTopBarBase,
            {
                screenName = EnumScreens.QuickStartSquadInviteFriends,
                navigation = a1.props.navigation,
            }
        )
    end

    if not v1 then
        v1 = configureTopBarWithNavigationOptions(a1.props.navigation)
    end

    local createElement_8 = Roact.createElement
    v2 = {}
    v2.layout = if not FFlagAppIaScrollAway or not v4 then
        Roact.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder}
        )
    else
        nil
    v2.topBar = v1
    local createElement_10 = Roact.createElement
    local v6 = {
        value = {
            left = a1.props.navigation.getScreenProps("appChatOuterPadding", 12),
            right = a1.props.navigation.getScreenProps("appChatOuterPadding", 12),
        },
    }
    local v7 = {}
    local createElement_11 = Roact.createElement
    local v8 = {BackgroundTransparency = 1, BorderSizePixel = 0}
    local v9 = if not FFlagAppIaScrollAway then
        UDim2.new(1, 0, 1, -a1.props.navigation.getScreenProps("topBarHeight", 0))
    else
        if not v4 then
            UDim2.new(1, 0, 1, -a1.props.navigation.getScreenProps("topBarHeight", 0))
        else
            UDim2.fromScale(1, 1)
    v8.Size = v9
    v7.navigatorFrame = createElement_11(
        "Frame",
        v8,
        {
            navigator = Roact.createElement(a1.getNavigator(a1.state.shouldReduceMotion), a1.props),
        }
    )
    v2.content = createElement_10(Provider, v6, v7)

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            ClipsDescendants = if not FFlagAppChatConsoleFocusFixes then true else nil,
        },
        {
            ChatLandingStackNavigator = createElement_8(
                AppChatNavigatorTelemetryProviders,
                {},
                v2
            ),
        }
    )
end

local v1 = {}
local v2 = {[EnumScreens.ChatLandingStack] = u205}
local v3 = {
    [GenericDialogType.EditChatGroupNameDialog] = {
        screen = EditChatGroupNameDialogScreen,
        navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
    },
}
local v4 = {}
v4[GenericDialogType.LeaveGroupDialog] = {
    screen = makeDialogScreenTelemetryWrapper(LeaveGroupDialogScreen),
    navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
}
local v5 = {}
v5[GenericDialogType.ParticipantDialog] = {
    screen = makeDialogScreenTelemetryWrapper(ParticipantDialogScreenDeprecated),
    navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
}
local v6 = {
    [GenericDialogType.RemoveUserDialog] = {
        screen = RemoveUserDialogScreen,
        navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
    },
}
local v7 = {
    [EnumScreens.CreateUnfilteredChatPartialModal] = {
        screen = CreateUnfilteredChatPartialModalScreen,
        navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
    },
}
local v8 = {
    [EnumScreens.LearnMorePartialModal] = {
        screen = LearnMorePartialModalScreen,
        navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
    },
}
v1[1] = v2
v1[2] = v3
v1[3] = v4
v1[4] = v5
v1[5] = v6
v1[6] = v7
v1[7] = v8

table.insert(
    v1,
    {
        [EnumScreens.AppChatReportAbuse] = {
            screen = AbuseReportScreen,
            navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
        },
    }
)

table.insert(
    v1,
    {
        [EnumScreens.BlockingModal] = {
            screen = BlockingModal,
            navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
        },
    }
)

table.insert(
    v1,
    {
        [EnumScreens.MessageContextMenu] = {
            screen = MessageContextMenuScreen,
            navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
        },
    }
)

if GetFFlagIsSquadEnabled() and GetFFlagEnableCrossExpVoice() then
    table.insert(
        v1,
        {
            [EnumScreens.SquadVoiceReportAbuse] = {
                screen = SquadVoiceAbuseReportScreen,
                navigationOptions = {backButtonEnabled = true, overlayEnabled = true},
            },
        }
    )
end

table.insert(
    v1,
    {
        [EnumScreens.ConversationOverlay] = {
            screen = ConversationOverlayScreen,
            navigationOptions = {
                transparent = true,
                overlayTransparency = 0.5,
                backButtonEnabled = true,
                overlayEnabled = true,
            },
        },
    }
)

table.insert(
    v1,
    {
        [EnumScreens.TrustedConnectionsUpsell] = {
            screen = TrustedFriendsUpsellScreen,
            navigationOptions = {
                transparent = true,
                overlayTransparency = 0.5,
                backButtonEnabled = true,
                overlayEnabled = true,
            },
        },
    }
)

table.insert(
    v1,
    {
        [EnumScreens.GroupOSADialog] = {
            screen = GroupOSADialogScreen,
            navigationOptions = {
                transparent = true,
                overlayTransparency = 0.5,
                backButtonEnabled = true,
                overlayEnabled = true,
            },
        },
    }
)

if FFlagEnablePartyVoiceChangersInLua then
    table.insert(
        v1,
        {
            [EnumScreens.SquadVoiceChangers] = {
                screen = SquadVoiceChangerOverlay,
                navigationOptions = {overlayEnabled = true, overlayTransparency = 0.5},
            },
        }
    )
end

return RoactNavigation.createRobloxStackNavigator(
    v1,
    {
        defaultNavigationOptions = if not FFlagAppChatDisableAbsorbInputSelectable then nil else {absorbInputSelectable = false},
        mode = RoactNavigation.StackPresentationStyle.Overlay,
    }
)