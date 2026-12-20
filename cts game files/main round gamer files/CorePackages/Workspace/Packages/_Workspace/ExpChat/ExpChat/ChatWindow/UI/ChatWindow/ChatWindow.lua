-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.ChatWindow.ChatWindow
-- Decompile time: 21.72 ms

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Dictionary = require(Parent.llama).Dictionary
local List = require(Parent.llama).List
local ExpChatShared = require(Parent.ExpChatShared)
local Config = require(ExpChat.Config)
local useInterpolatedClientSettings = require(ExpChat.ClientSettings.useInterpolatedClientSettings)
local GetChatStatusStore = require(ExpChat.Stores.GetChatStatusStore)
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local GetGlobalChatTooltipStore = require(ExpChat.Stores.GetGlobalChatTooltipStore)
local GetChatTooltipStore = require(ExpChat.Stores.GetChatTooltipStore)
local UI = script:FindFirstAncestor("UI")
local ScrollingView = require(UI.ScrollingView)
local TopBanner = require(UI.TopBanner)
local GlobalChatTooltip = require(UI.GlobalChatTooltip)
local isChatRegionLocked = require(ExpChat.isChatRegionLocked)
local showChatEnabledUI = require(ExpChat.showChatEnabledUI)
local useUserExperiment = require(Parent.RoactAppExperiment).useUserExperiment
local FStringReportingIXPLayer = require(Parent.SharedFlags).FStringReportingIXPLayer
local GetFFlagEnableChatLineReporting = require(Parent.SharedFlags).GetFFlagEnableChatLineReporting
local GetFFlagMemoizeChatReportingMenu = require(Parent.SharedFlags).GetFFlagMemoizeChatReportingMenu
local getFFlagChatWindowUseCallbackOptimizations = require(ExpChat.Flags.getFFlagChatWindowUseCallbackOptimizations)
local FFlagExpChatEnableV2ChatWindow = require(ExpChat.Flags.FFlagExpChatEnableV2ChatWindow)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatTopBannerForPresetChatAccess = require(ExpChat.Flags.FFlagExpChatTopBannerForPresetChatAccess)
local useIsARButtonVisible = require(ExpChat.useIsARButtonVisible)
local ExpChatPerfTracker = require(Parent.ChatUIPrimitives).Telemetry.ExpChatPerfTracker
local FFlagExpChatPerfTrackerTabName = require(Parent.ChatUIPrimitives).Flags.FFlagExpChatPerfTrackerTabName
local FFlagExpChatRewriteInline = require(ExpChat.Flags.FFlagExpChatRewriteInline)
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local FFlagExpChatUseUnifiedTooltipStore = ExpChatShared.Flags.FFlagExpChatUseUnifiedTooltipStore
local FFlagExpChatRenderHistoricalMessages = require(ExpChat.Flags.FFlagExpChatRenderHistoricalMessages)
local u126 = {LayoutOrder = 1, showTranslationButton = false}
u126.size = UDim2.fromScale(1, 1)
u126.messages = if not FFlagExpChatEnableV2ChatWindow then {} else nil
local ChatWindowBackgroundTransparency = if not GetFFlagMemoizeChatReportingMenu() then
    Config.ChatWindowBackgroundTransparency
else
    React.createBinding(Config.ChatWindowBackgroundTransparency)
u126.transparencyValue = ChatWindowBackgroundTransparency
u126.textTransparency = React.createBinding(0)
u126.mutedUserIds = {}
u126.verifiedUserIds = {}

return (React.memo(function(a1)
    -- Line: 59
    -- upvalues: Dictionary (val), u126 (val), useInterpolatedClientSettings (val), FFlagExpChatPresetChatEnabled (val)
    -- upvalues: FFlagExpChatTopBannerForPresetChatAccess (val), useIsARButtonVisible (val), GetChatStatusStore (val)
    -- upvalues: SignalsReact (val), showChatEnabledUI (val), FFlagExpChatUseUnifiedTooltipStore (val)
    -- upvalues: GetChatTooltipStore (val), GetGlobalChatTooltipStore (val), React (val)
    -- upvalues: GetFFlagMemoizeChatReportingMenu (val), FFlagExpChatEnableV2ChatWindow (val), GetMessagesStore (val)
    -- upvalues: List (val), GetFFlagTextChatEnableUniverseChatTabs (val), GetFFlagEnableChatLineReporting (val)
    -- upvalues: useUserExperiment (val), FStringReportingIXPLayer (val)
    -- upvalues: getFFlagChatWindowUseCallbackOptimizations (val), FFlagExpChatPerfTrackerTabName (val)
    -- upvalues: ExpChatPerfTracker (val), FFlagExpChatRewriteInline (val), FFlagExpChatRenderHistoricalMessages (val)
    -- upvalues: Config (val), isChatRegionLocked (val), TopBanner (val), ScrollingView (val), TextChatService (val)
    -- upvalues: GlobalChatTooltip (val)
    local v1, v2, v3, v4, v5
    local u5 = Dictionary.join(u126, a1)
    local chatWindowSettings = u5.chatWindowSettings
    local BackgroundTransparency = useInterpolatedClientSettings(chatWindowSettings).BackgroundTransparency
    local BackgroundColor3 = useInterpolatedClientSettings(chatWindowSettings).BackgroundColor3
    local v6 = if not FFlagExpChatPresetChatEnabled or not FFlagExpChatTopBannerForPresetChatAccess then
        showChatEnabledUI((SignalsReact.useSignalState((GetChatStatusStore(false)).getChatStatus)))
    else
        useIsARButtonVisible()
    local v7 = if not FFlagExpChatUseUnifiedTooltipStore then
        SignalsReact.useSignalState((GetGlobalChatTooltipStore(false)).getIsGlobalChatTooltipEligible)
    else
        SignalsReact.useSignalState((GetChatTooltipStore(false)).getIsEligible("GlobalChatTooltip"))

    if FFlagExpChatUseUnifiedTooltipStore then
        local setIsChatWindowOpen = GetChatTooltipStore(false).setIsChatWindowOpen
        local useEffect = React.useEffect
        v1 = {u5.visible, setIsChatWindowOpen}

        useEffect(
            function() -- Line: 86; upvalues: setIsChatWindowOpen (val), u5 (val)
                setIsChatWindowOpen(u5.visible)
                return function() -- Line: 88; upvalues: setIsChatWindowOpen (upval)
                    setIsChatWindowOpen(false)
                end
            end,
            v1
        )
    end

    local v8 = nil

    if GetFFlagMemoizeChatReportingMenu() and not FFlagExpChatEnableV2ChatWindow then
        local u85 = React.useRef(if not FFlagExpChatEnableV2ChatWindow then u5.messages else nil)
        local useEffect_2 = React.useEffect
        v2 = {if not FFlagExpChatEnableV2ChatWindow then u5.messages else nil}

        useEffect_2(
            function() -- Line: 98; upvalues: u85 (ref), FFlagExpChatEnableV2ChatWindow (upval), u5 (val)
                u85.current = if not FFlagExpChatEnableV2ChatWindow then u5.messages else nil
            end,
            v2
        )

        v8 = React.useCallback(
            function() -- Line: 102; upvalues: u85 (ref)
                return u85.current
            end,
            {}
        )
    end

    if FFlagExpChatEnableV2ChatWindow then
        local useCallback_2 = React.useCallback
        v2 = {
            u5.isChannelBarVisible,
            u5.targetTextChannel,
            if not GetFFlagTextChatEnableUniverseChatTabs() then nil else u5.selectedChannelName,
        }
        v8 = useCallback_2(
            function()
                -- Line: 108
                -- upvalues: GetMessagesStore (upval), u5 (val), List (upval)
                -- upvalues: GetFFlagTextChatEnableUniverseChatTabs (upval)
                local v1 = GetMessagesStore(false)
                local u3 = {}
                u3.windowMessagesInOrderByTabId = v1.getWindowMessagesInOrderByTabId(false)
                u3.byMessageId = v1.getByMessageId(false)
                u3.windowMessagesInOrder = v1.getWindowMessagesInOrder(false)

                if not u5.isChannelBarVisible then
                    return List.map(
                        u3.windowMessagesInOrder,
                        function(a1) -- Line: 117; upvalues: u3 (val)
                            return u3.byMessageId[a1]
                        end
                    )
                end

                if not GetFFlagTextChatEnableUniverseChatTabs() then
                    if u5.targetTextChannel then
                        return List.map(
                            u3.windowMessagesInOrderByTabId[u5.targetTextChannel.Name] or {},
                            function(a1) -- Line: 140; upvalues: u3 (val)
                                return u3.byMessageId[a1]
                            end
                        )
                    end

                    return {}
                end

                local selectedChannelName = u5.selectedChannelName

                if u5.targetTextChannel
                    and u3.windowMessagesInOrderByTabId[u5.targetTextChannel.Name] then
                    selectedChannelName = u5.targetTextChannel.Name
                end

                if selectedChannelName then
                    return List.map(
                        u3.windowMessagesInOrderByTabId[selectedChannelName] or {},
                        function(a1) -- Line: 132; upvalues: u3 (val)
                            return u3.byMessageId[a1]
                        end
                    )
                end

                return {}
            end,
            v2
        )
    end

    local v9 = if not GetFFlagEnableChatLineReporting() then
        false
    else
        useUserExperiment(
            {FStringReportingIXPLayer},
            function(a1) -- Line: 158; upvalues: FStringReportingIXPLayer (upval)
                local v1 = a1[FStringReportingIXPLayer] or {}
                return v1.EnableChatLineReporting
            end
        )
    local useCallback_3 = React.useCallback
    local v10 = if not getFFlagChatWindowUseCallbackOptimizations() then nil else {u5.transparencyValue}
    v1 = useCallback_3(
        function(a1, a2) -- Line: 164; upvalues: u5 (val)
            if type(a2) == "number" then
                return u5.transparencyValue
            end

            return a2:map(function(a1_2) -- Line: 169; upvalues: a1 (val); types: a1_2: number
                return a1 + a1_2 * (1 - a1)
            end)
        end,
        v10
    )
    local useCallback_4 = React.useCallback
    local v11 = if not getFFlagChatWindowUseCallbackOptimizations() then
        nil
    else
        {u5.resetTargetChannel, u5.activateWhisperMode}
    v2 = useCallback_4(
        function(a1) -- Line: 175; upvalues: u5 (val)
            u5.resetTargetChannel()

            local v1 = tonumber(a1.userId)

            if v1 then
                u5.activateWhisperMode(v1)
            end
        end,
        v11
    )
    local u166 = u5.selectedChannelName or "UNKNOWN_TAB"
    local u169 = if not FFlagExpChatPerfTrackerTabName then nil else {tabName = u166}

    React.useEffect(
        function() -- Line: 189; upvalues: ExpChatPerfTracker (upval), u169 (val)
            ExpChatPerfTracker.finish(
                ExpChatPerfTracker.Events.ChatWindowMountTTI,
                {},
                u169
            )
            return function() -- Line: 191; upvalues: ExpChatPerfTracker (upval)
                ExpChatPerfTracker.cancelAll()
            end
        end,
        {}
    )

    local v12 = {u166}
    React.useEffect(
        function() -- Line: 195; upvalues: ExpChatPerfTracker (upval), u166 (val), u169 (val)
            ExpChatPerfTracker.finish(
                ExpChatPerfTracker.Events.ChatWindowTabSwitchTTI,
                {tabId = u166},
                u169
            )
        end,
        v12
    )

    local v13 = {}

    if FFlagExpChatEnableV2ChatWindow then
        v13 = {
            showTranslationButton = u5.showTranslationButton,
            chatWindowSettings = u5.chatWindowSettings,
            textTransparency = u5.textTransparency,
            onTextMessageLabelButtonActivated = v2,
            isSpatialUIEnabled = u5.isSpatialUIEnabled,
            chatWindowTransparencyBindable = if not FFlagExpChatRewriteInline then nil else u5.transparencyValue,
            visible = u5.visible,
            selectedChannelName = if not GetFFlagTextChatEnableUniverseChatTabs() then nil else u5.selectedChannelName,
            historicalMessageCountSignal = if not FFlagExpChatRenderHistoricalMessages then
                nil
            else
                GetMessagesStore(false).getHistoricalWindowMessageCount,
        }
    end

    v13.messageComponentsSignal = u5.messageComponentsSignal
    local v14 = u5.textTransparency:map(function(a1) -- Line: 219; upvalues: Config (upval); types: a1: number
        return a1 < Config.ChatWindowMessageHideRootFadeThreshold
    end)

    if u5.disableLineReporting or isChatRegionLocked() or not v6 or not v9 then
        v3 = nil
    else
        local createElement = React.createElement
        local v15 = {backgroundColor3 = BackgroundColor3, backgroundTransparency = BackgroundTransparency}
        local transparencyValue_2 = if not GetFFlagMemoizeChatReportingMenu() then
            v1(BackgroundTransparency, u5.transparencyValue)
        else
            u5.transparencyValue
        v15.iconTransparency = transparencyValue_2
        v15.onFocus = u5.onFocus
        v15.onUnfocus = u5.onUnfocus
        v15.getMessages = if not GetFFlagMemoizeChatReportingMenu() then nil else v8
        v15.messages = if GetFFlagMemoizeChatReportingMenu() then nil else u5.messages
        v3 = createElement(TopBanner, v15)
    end

    local v16 = React.createElement(
        ScrollingView,
        Dictionary.join(
            {
                size = u5.size,
                isChannelBarVisible = u5.isChannelBarVisible,
                scrollResetKey = u5.scrollResetKey,
                scrollToTopOnReset = u5.scrollToTopOnReset,
                onCanvasPositionChanged = u5.onCanvasPositionChanged,
                contentTopPadding = u5.contentTopPadding,
            },
            v13
        )
    )
    local createElement_3 = React.createElement
    local v17 = {
        BackgroundColor3 = BackgroundColor3,
        BorderSizePixel = 0,
        LayoutOrder = u5.LayoutOrder,
        Size = u5.size,
        Visible = u5.visible,
        BackgroundTransparency = if not u5.suppressBackground then v1(BackgroundTransparency, u5.transparencyValue) else 1,
    }
    local AbsoluteSize = React.Change.AbsoluteSize

    if not getFFlagChatWindowUseCallbackOptimizations() then
        function v4(a1) -- Line: 271; upvalues: TextChatService (upval), u5 (val)
            local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")

            if ChatWindowConfiguration and u5.onAbsoluteSizeChanged then
                u5.onAbsoluteSizeChanged(a1, ChatWindowConfiguration)
            end
        end
    else
        local useCallback_5 = React.useCallback
        v5 = {TextChatService, u5.onAbsoluteSizeChanged}
        v4 = useCallback_5(
            function(a1) -- Line: 265; upvalues: TextChatService (upval), u5 (val)
                local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")

                if ChatWindowConfiguration and u5.onAbsoluteSizeChanged then
                    u5.onAbsoluteSizeChanged(a1, ChatWindowConfiguration)
                end
            end,
            v5
        )
    end

    v17[AbsoluteSize] = v4
    local AbsolutePosition = React.Change.AbsolutePosition

    if not getFFlagChatWindowUseCallbackOptimizations() then
        function v4(a1) -- Line: 284; upvalues: TextChatService (upval), u5 (val)
            local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")

            if ChatWindowConfiguration and u5.onAbsoluteSizeChanged then
                u5.onAbsolutePositionChanged(a1, ChatWindowConfiguration)
            end
        end
    else
        local useCallback_6 = React.useCallback
        v5 = {TextChatService, u5.onAbsolutePositionChanged}
        v4 = useCallback_6(
            function(a1) -- Line: 278; upvalues: TextChatService (upval), u5 (val)
                local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")

                if ChatWindowConfiguration and u5.onAbsoluteSizeChanged then
                    u5.onAbsolutePositionChanged(a1, ChatWindowConfiguration)
                end
            end,
            v5
        )
    end

    v17[AbsolutePosition] = v4
    local v18 = {}
    local createElement_4 = React.createElement
    v5 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    v5[React.Event.MouseEnter] = u5.onHovered
    v5[React.Event.MouseLeave] = u5.onUnhovered
    v18.hoverLayer = createElement_4("Frame", v5)
    local createElement_5 = React.createElement
    v5 = {}
    local v19 = if not u5.isSpatialUIEnabled then
        Vector2.new(Config.ChatWindowMaxWidth, Config.ChatWindowMaxHeight)
    else
        Vector2.new((1 / 0), 400)
    v5.MaxSize = v19
    v18.uiSizeConstraint = createElement_5("UISizeConstraint", v5)
    v18.contentFrame = React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Visible = v14},
        {TopBanner = v3, scrollingView = v16}
    )
    v18.GlobalChatTooltip = if not v7 then
        nil
    else
        React.createElement(
            GlobalChatTooltip,
            {
                visible = u5.visible,
                targetTextChannel = u5.targetTextChannel,
                chatStatus = nil,
            }
        )

    return (createElement_3("Frame", v17, v18))
end))