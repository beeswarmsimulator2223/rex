-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.FriendsChatMain
-- Decompile time: 30.07 ms

local u229, u245, v1
local LocalizationService = game:GetService("LocalizationService")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Foundation = require(Parent.Foundation)
local EnumScreens = require(Parent.AppChat.EnumScreens)
local GetChatModerationStatusDataHydration = require(Parent.AppChat.GetChatModerationStatusDataHydration)
local InExperienceAppChatModal = require(Parent.AppChat.InExperienceAppChatModal)
local IXPNavigationUtils = require(Parent.AppChat.IXPNavigationUtils)
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.RobloxAppLocales).Localization
local useChatWindowSettings = require(Parent.ExpChatIntegration.useChatWindowSettings)
local AppTelemetryLayer = require(Parent.AppChat.AppTelemetryLayer)
local ChatPlacementContext = require(Parent.AppChat.ChatPlacementContext)
local ChatSessionRefCount = require(Parent.AppChat.ChatSessionRefCount)
local useAppChatUpdateSession = require(Parent.AppChat.useAppChatUpdateSession)
local useGetAndSetRef = require(Parent.AppChat.useGetAndSetRef)
local usePartyChatReactiveFeatureRestriction = require(Parent.AppChat.usePartyChatReactiveFeatureRestriction)
local SocialCommon = require(Parent.SocialCommon)
local FriendsChatTabName = require(script.Parent.FriendsChatTabName)
local ConversationList = require(script.Parent.ConversationList)
local FriendsChatConversationWindow = require(script.Parent.ConversationWindow.FriendsChatConversationWindow)
local GetFriendsChatNavigationStore = require(script.Parent.Stores.GetFriendsChatNavigationStore)
local GetFriendsChatRealtimeStore = require(script.Parent.Stores.GetFriendsChatRealtimeStore)
local useFriendsChatVisibilityTelemetry = require(script.Parent.Telemetry.App.useFriendsChatVisibilityTelemetry)
local FriendsChatLandingTelemetryProviders = require(script.Parent.Telemetry.ChatLanding.FriendsChatLandingTelemetryProviders)
local FriendsChatConversationTelemetryProviders = require(script.Parent.Telemetry.ChatConversation.FriendsChatConversationTelemetryProviders)
local ExpChatPerfTracker = require(Parent.ChatUIPrimitives).Telemetry.ExpChatPerfTracker
local SharedFlags = require(Parent.SharedFlags)
local FFlagAppChatReactiveFeatureRestrictions = SharedFlags.FFlagAppChatReactiveFeatureRestrictions
local FFlagFriendsChatConversationListFocusNav = SharedFlags.FFlagFriendsChatConversationListFocusNav
local FFlagFriendsChatFocusInputOnConversationActivated = require(script.Parent.Flags.FFlagFriendsChatFocusInputOnConversationActivated)
local FFlagFriendsChatIxpScreenExposure = require(script.Parent.Flags.FFlagFriendsChatIxpScreenExposure)
local FStringFriendsChatLandingPageIxpLayer = require(script.Parent.Flags.FStringFriendsChatLandingPageIxpLayer)
local FStringFriendsChatConversationPageIxpLayer = require(script.Parent.Flags.FStringFriendsChatConversationPageIxpLayer)
local FFlagFriendsChatIxpParallelScreenLayers = require(script.Parent.Flags.FFlagFriendsChatIxpParallelScreenLayers)
local FStringFriendsChatLandingConversationRowsIxpLayer = require(script.Parent.Flags.FStringFriendsChatLandingConversationRowsIxpLayer)
local FStringFriendsChatLandingConversationListIxpLayer = require(script.Parent.Flags.FStringFriendsChatLandingConversationListIxpLayer)
local FStringFriendsChatLandingPerformanceIxpLayer = require(script.Parent.Flags.FStringFriendsChatLandingPerformanceIxpLayer)
local FStringFriendsChatConversationComposerIxpLayer = require(script.Parent.Flags.FStringFriendsChatConversationComposerIxpLayer)
local FStringFriendsChatConversationMessagesIxpLayer = require(script.Parent.Flags.FStringFriendsChatConversationMessagesIxpLayer)
local FStringFriendsChatConversationPerformanceIxpLayer = require(script.Parent.Flags.FStringFriendsChatConversationPerformanceIxpLayer)
local u215 = IXPNavigationUtils.createExposureHandler(FStringFriendsChatLandingPageIxpLayer)
local u218 = IXPNavigationUtils.createExposureHandler(FStringFriendsChatConversationPageIxpLayer)

if not FFlagFriendsChatIxpParallelScreenLayers then
    u229 = {}
else
    u229 = {}
    local v2 = IXPNavigationUtils.createExposureHandler(FStringFriendsChatLandingConversationRowsIxpLayer)
    v1 = IXPNavigationUtils.createExposureHandler(FStringFriendsChatLandingConversationListIxpLayer)
    u229[1] = v2
    u229[2] = v1
    u229[3] = IXPNavigationUtils.createExposureHandler(FStringFriendsChatLandingPerformanceIxpLayer)
end

if not FFlagFriendsChatIxpParallelScreenLayers then
    u245 = {}
else
    u245 = {}
    v1 = IXPNavigationUtils.createExposureHandler(FStringFriendsChatConversationComposerIxpLayer)
    local v3 = IXPNavigationUtils.createExposureHandler(FStringFriendsChatConversationMessagesIxpLayer)
    u245[1] = v1
    u245[2] = v3
    u245[3] = IXPNavigationUtils.createExposureHandler(FStringFriendsChatConversationPerformanceIxpLayer)
end

local function FriendsChatMainContent(a1)
    -- Line: 102
    -- upvalues: useFriendsChatVisibilityTelemetry (val), useChatWindowSettings (val), React (val)
    -- upvalues: GetChatModerationStatusDataHydration (val), GetFriendsChatNavigationStore (val)
    -- upvalues: GetFriendsChatRealtimeStore (val), FFlagFriendsChatConversationListFocusNav (val)
    -- upvalues: ReactFocusNavigation (val), FFlagAppChatReactiveFeatureRestrictions (val)
    -- upvalues: usePartyChatReactiveFeatureRestriction (val), ExpChatPerfTracker (val), FriendsChatTabName (val)
    -- upvalues: SignalsReact (val), FFlagFriendsChatIxpScreenExposure (val), u218 (val), u215 (val)
    -- upvalues: FFlagFriendsChatIxpParallelScreenLayers (val), u245 (val), u229 (val), Players (val)
    -- upvalues: Localization (val), LocalizationService (val), FFlagFriendsChatFocusInputOnConversationActivated (val)
    -- upvalues: ChatSessionRefCount (val), InExperienceAppChatModal (val), EnumScreens (val), SocialCommon (val)
    -- upvalues: FriendsChatLandingTelemetryProviders (val), ConversationList (val)
    -- upvalues: FriendsChatConversationTelemetryProviders (val), FriendsChatConversationWindow (val)
    -- upvalues: LocalizationProvider (val), Foundation (val)
    -- types: a1: table
    local v1
    useFriendsChatVisibilityTelemetry()

    local u4 = useChatWindowSettings()
    local v2 = {u4}
    local v3 = React.useMemo(
        function() -- Line: 106; upvalues: u4 (val)
            return {
                BackgroundColor3 = u4.ChatWindowBackgroundColor3,
                BackgroundTransparency = u4.ChatWindowBackgroundTransparency,
            }
        end,
        v2
    )
    local u13 = GetChatModerationStatusDataHydration(false)
    local u16 = GetFriendsChatNavigationStore(false)
    local u19 = GetFriendsChatRealtimeStore(false)
    local u27 = nil

    if FFlagFriendsChatConversationListFocusNav then
        u27 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
    end

    if FFlagAppChatReactiveFeatureRestrictions then
        usePartyChatReactiveFeatureRestriction(true)
    end

    local v4 = {u19}
    React.useEffect(
        function() -- Line: 136; upvalues: u19 (val)
            u19.markFriendsTabEntered()
        end,
        v4
    )

    v4 = {u13}
    React.useEffect(
        function() -- Line: 139; upvalues: FFlagAppChatReactiveFeatureRestrictions (upval), u13 (val)
            if not FFlagAppChatReactiveFeatureRestrictions then
                u13.getUserStatus()
            end
        end,
        v4
    )

    React.useEffect(
        function() -- Line: 145; upvalues: ExpChatPerfTracker (upval), FriendsChatTabName (upval)
            ExpChatPerfTracker.finish(
                ExpChatPerfTracker.Events.ChatWindowMountTTI,
                {},
                {tabName = FriendsChatTabName}
            )
            return function() -- Line: 147; upvalues: ExpChatPerfTracker (upval)
                ExpChatPerfTracker.cancelAll()
            end
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 151; upvalues: ExpChatPerfTracker (upval), FriendsChatTabName (upval)
            ExpChatPerfTracker.finish(
                ExpChatPerfTracker.Events.ChatWindowTabSwitchTTI,
                {tabId = FriendsChatTabName},
                {tabName = FriendsChatTabName}
            )
        end,
        {}
    )

    local u63 = SignalsReact.useSignalState(u16.getEffectiveConversationId)

    if FFlagFriendsChatIxpScreenExposure then
        v1 = u63 ~= nil
        v4 = React.useRef(nil)

        if v4.current ~= v1 then
            v4.current = v1
            pcall(if not v1 then u215 else u218)

            if FFlagFriendsChatIxpParallelScreenLayers then
                for i, j in if not v1 then u229 else u245 do
                    pcall(j)
                end
            end
        end
    end

    v1 = a1.chatWindowSettings or v3
    v4 = a1.parentLayoutOrder or 1
    local LocalPlayer = Players.LocalPlayer
    local v5 = if not LocalPlayer then nil else tostring(LocalPlayer.UserId)
    local v6 = React.useMemo(
        function() -- Line: 185; upvalues: Localization (upval), LocalizationService (upval)
            return Localization.new(LocalizationService.RobloxLocaleId)
        end,
        {}
    )
    local v7 = {u19, u63}

    React.useEffect(
        function() -- Line: 189; upvalues: u19 (val), u63 (val)
            u19.setActiveConversationId(u63)
            return function() -- Line: 191; upvalues: u19 (upval)
                u19.setActiveConversationId(nil)
            end
        end,
        v7
    )

    local u160 = nil

    if FFlagFriendsChatConversationListFocusNav then
        local v8 = {u27}
        u160 = React.useCallback(
            function() -- Line: 204; upvalues: u27 (ref)
                local v1 = false

                if u27 ~= nil then
                    v1 = u27.focusedGuiObject:getValue() ~= nil
                end

                return v1
            end,
            v8
        )
    end

    return (React.createElement(
        LocalizationProvider,
        {localization = v6},
        {
            Content = React.createElement(
                Foundation.FoundationProvider,
                {colorMode = Foundation.Enums.ColorMode.Dark},
                {
                    Content = if u63 ~= nil then
                        React.createElement(
                            FriendsChatConversationTelemetryProviders,
                            {conversationId = u63},
                            {
                                ConversationWindow = React.createElement(
                                    FriendsChatConversationWindow,
                                    {
                                        conversationId = u63,
                                        parentLayoutOrder = v4,
                                        chatWindowSettings = v1,
                                        transparencyValue = a1.transparencyValue,
                                        textTransparency = a1.textTransparency,
                                        isSpatialUIEnabled = a1.isSpatialUIEnabled,
                                        isChannelBarVisible = a1.isChannelBarVisible,
                                        onHovered = a1.onHovered,
                                        onUnhovered = a1.onUnhovered,
                                        onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                                        onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
                                        onBack = React.useCallback(
                                            function()
                                                -- Line: 222
                                                -- upvalues: FFlagFriendsChatConversationListFocusNav (upval)
                                                -- upvalues: u160 (ref), u16 (val)
                                                if FFlagFriendsChatConversationListFocusNav and u160() then
                                                    u16.requestFocusConversationList()
                                                end

                                                u16.setSelectedConversationId(nil)
                                            end,
                                            {u16, u160}
                                        ),
                                        onOpenDetails = React.useCallback(
                                            function(a1)
                                                -- Line: 231
                                                -- upvalues: ChatSessionRefCount (upval)
                                                -- upvalues: InExperienceAppChatModal (upval), EnumScreens (upval)
                                                -- upvalues: SocialCommon (upval)
                                                -- types: a1: string
                                                ChatSessionRefCount.reserve()
                                                InExperienceAppChatModal.default:openToScreen({screen = EnumScreens.ChatDetails, params = {rooted = true, conversationId = a1, entryPoint = SocialCommon.Enums.ChatEntryPointNames.ExperienceChatTabBar}})
                                            end,
                                            {}
                                        ),
                                        onFriendPlaceholderConversationCreated = React.useCallback(
                                            function(a1) -- Line: 243; upvalues: u16 (val); types: a1: string
                                                u16.setSelectedConversationId(a1)
                                            end,
                                            {u16}
                                        ),
                                    }
                                ),
                            }
                        )
                    else
                        React.createElement(
                            FriendsChatLandingTelemetryProviders,
                            nil,
                            {
                                ConversationList = React.createElement(
                                    ConversationList,
                                    {
                                        LayoutOrder = v4,
                                        chatWindowSettings = v1,
                                        transparencyValue = a1.transparencyValue,
                                        textTransparency = a1.textTransparency,
                                        isSpatialUIEnabled = a1.isSpatialUIEnabled,
                                        onHovered = a1.onHovered,
                                        onUnhovered = a1.onUnhovered,
                                        onAbsoluteSizeChanged = a1.onAbsoluteSizeChanged,
                                        onAbsolutePositionChanged = a1.onAbsolutePositionChanged,
                                        onConversationActivated = React.useCallback(
                                            function(a1)
                                                -- Line: 209
                                                -- upvalues: FFlagFriendsChatConversationListFocusNav (upval)
                                                -- upvalues: u160 (ref)
                                                -- upvalues: FFlagFriendsChatFocusInputOnConversationActivated (upval)
                                                -- upvalues: u16 (val)
                                                -- types: a1: string
                                                if not FFlagFriendsChatConversationListFocusNav then
                                                    if FFlagFriendsChatFocusInputOnConversationActivated then
                                                        u16.requestFocusInputBar()
                                                    end
                                                elseif u160() or FFlagFriendsChatFocusInputOnConversationActivated then
                                                    u16.requestFocusInputBar()
                                                end

                                                u16.setSelectedConversationId(a1)
                                            end,
                                            {u16, u160}
                                        ),
                                        localUserId = v5,
                                    }
                                ),
                            }
                        ),
                }
            ),
        }
    ))
end

return function(a1)
    -- Line: 298
    -- upvalues: Players (val), LocalizationService (val), RbxAnalyticsService (val), useAppChatUpdateSession (val)
    -- upvalues: React (val), SocialCommon (val), ChatPlacementContext (val), useGetAndSetRef (val)
    -- upvalues: AppTelemetryLayer (val), FriendsChatMainContent (val)
    -- types: a1: table
    local LocalPlayer = Players.LocalPlayer
    local u6 = if not LocalPlayer then "unknown" else tostring(LocalPlayer.UserId)
    local RobloxLocaleId = LocalizationService.RobloxLocaleId
    local PlaySessionId = RbxAnalyticsService:GetPlaySessionId()

    useAppChatUpdateSession()

    local v1 = {RobloxLocaleId, u6, PlaySessionId}
    local u23 = React.useMemo(
        function()
            -- Line: 306
            -- upvalues: RobloxLocaleId (val), SocialCommon (upval), u6 (val), ChatPlacementContext (upval)
            -- upvalues: PlaySessionId (val)
            return {
                context = "platformChat",
                locale = RobloxLocaleId,
                entryPoint = SocialCommon.Enums.ChatEntryPointNames.ExperienceChatTabBar,
                userId = u6,
                placement = ChatPlacementContext.Enum.InExperienceFriendsTab,
                playSessionId = PlaySessionId,
            }
        end,
        v1
    )
    local v2, u27 = useGetAndSetRef(u23)
    local v3 = {u23, u27}

    React.useEffect(
        function() -- Line: 320; upvalues: u27 (val), u23 (val)
            u27(u23)
        end,
        v3
    )

    return React.createElement(
        AppTelemetryLayer.Provider,
        {value = v2},
        {Content = React.createElement(FriendsChatMainContent, a1)}
    )
end