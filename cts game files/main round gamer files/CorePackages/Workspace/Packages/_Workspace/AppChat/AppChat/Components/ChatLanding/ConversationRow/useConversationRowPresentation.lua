-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRow.useConversationRowPresentation
-- Decompile time: 10.74 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)
local useThemeBackground = require(Parent.ThemeBackground).useThemeBackground
local useRelativeTimestampBinding = require(AppChat.Hooks.useRelativeTimestampBinding)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local GetConversationViewModelStore = require(AppChat.Stores.GetConversationViewModelStore)
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local FFlagAppChatUseActivationOnFocus = require(Parent.SharedFlags).FFlagAppChatUseActivationOnFocus
local conversationFocusActivationDelaySeconds = require(AppChat.Flags.conversationFocusActivationDelaySeconds)
local useIsRobloxSubscriber = require(Parent.UserProfiles).Hooks.useIsRobloxSubscriber
local useGetOneToOneFriendIdFromConversationId = require(AppChat.Hooks.useGetOneToOneFriendIdFromConversationId)
local useActivationOnFocus = require(Parent.FocusNavigationUtils).useActivationOnFocus
local useConversationRowActivation = require(script.Parent.useConversationRowActivation)
local normalizeConversationForTelemetry = require(script.Parent.normalizeConversationForTelemetry)

local function isShowingSquadButton(a1, a2, a3) -- Line: 66; types: a1: boolean, a2: boolean, a3: boolean?
    local v1 = false

    if a3 == true then
        v1 = a1 and a2
    end

    return v1
end

return function(a1)
    -- Line: 70
    -- upvalues: GetConversationStore (val), GetConversationViewModelStore (val), React (val), Signals (val)
    -- upvalues: SignalsReact (val), useChatPagePadding (val), ChatPlacementContext (val), useThemeBackground (val)
    -- upvalues: useTelemetry (val), ChatLandingTelemetryLayer (val), useRelativeTimestampBinding (val)
    -- upvalues: useLocalization (val), useGetOneToOneFriendIdFromConversationId (val), useIsRobloxSubscriber (val)
    -- upvalues: FFlagEnableBlackbirdCheck (val), useConversationRowActivation (val)
    -- upvalues: FFlagAppChatUseActivationOnFocus (val), useActivationOnFocus (val)
    -- upvalues: conversationFocusActivationDelaySeconds (val), ReactFocusNavigation (val)
    -- upvalues: normalizeConversationForTelemetry (val)
    -- types: a1: table
    local u3 = GetConversationStore(false)
    local u6 = GetConversationViewModelStore(false)
    local useMemo = React.useMemo
    local v1 = {u6, a1.conversationId}
    local v2 = useMemo(
        function() -- Line: 73; upvalues: u6 (val), a1 (val)
            return {
                title = u6.getTitle(a1.conversationId),
                subtitle = u6.getSubtitle(a1.conversationId),
                isSubtitlePending = u6.getIsSubtitlePending(a1.conversationId),
                hasUnreadMessages = u6.getHasUnreadMessages(a1.conversationId),
                hasGroupUp = u6.getHasGroupUp(a1.conversationId),
                shouldShowOSA = u6.getShouldShowOSA(a1.conversationId),
                shouldShowU13ChatOptIn = u6.getShouldShowU13ChatOptIn(a1.conversationId),
                conversationType = u6.getConversationType(a1.conversationId),
                unixTime = u6.getUnixTime(a1.conversationId),
                testId = u6.getTestId(a1.conversationId),
                locatorTitle = u6.getLocatorTitle(a1.conversationId),
            }
        end,
        v1
    )
    local useMemo_2 = React.useMemo
    local v3 = {u3, a1.conversationId}
    v1 = SignalsReact.useSignalState(
        (useMemo_2(
            function() -- Line: 88; upvalues: Signals (upval), u3 (val), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 89; upvalues: u3 (upval), a1 (upval)
                    return u3.getConversation(a1.conversationId, a1_2)
                end)
            end,
            v3
        ))
    )
    v3 = SignalsReact.useSignalState(v2.title)
    local v4 = SignalsReact.useSignalState(v2.subtitle)
    local v5 = SignalsReact.useSignalState(v2.isSubtitlePending)
    local v6 = SignalsReact.useSignalState(v2.hasUnreadMessages)
    local v7 = SignalsReact.useSignalState(v2.hasGroupUp)
    local v8 = SignalsReact.useSignalState(v2.shouldShowOSA)
    local v9 = SignalsReact.useSignalState(v2.shouldShowU13ChatOptIn)
    local v10 = SignalsReact.useSignalState(v2.conversationType)
    local v11 = SignalsReact.useSignalState(v2.unixTime)
    local v12 = SignalsReact.useSignalState(v2.testId)
    local v13 = SignalsReact.useSignalState(v2.locatorTitle)
    local u70 = v3 ~= nil
    local v14 = useChatPagePadding()
    local v15 = ChatPlacementContext.useChatPlacementContext()
    local v16 = useThemeBackground() ~= nil
    local v17 = useTelemetry(ChatLandingTelemetryLayer.Context)
    local v18 = useRelativeTimestampBinding(v11)
    local v19 = useLocalization({pendingSubtitleText = "Feature.Chat.Message.MessageUnavailable"})
    local v20 = useGetOneToOneFriendIdFromConversationId(a1.conversationId)
    local v21 = useIsRobloxSubscriber(if not FFlagEnableBlackbirdCheck then nil else v20)
    local u124 = useConversationRowActivation({
        conversationId = a1.conversationId,
        hasConversation = u70,
        shouldShowOSA = v8,
        shouldShowU13ChatOptIn = v9,
        conversationType = v10,
        onActivated = a1.onActivated,
        onSquadJoinButtonActivated = a1.onSquadJoinButtonActivated,
        fireClickEvent = a1.fireClickEvent,
        telemetry = v17,
    })
    local v22 = false

    if a1.isSquadEnabled == true then
        v22 = u70 and v7
    end

    local v23 = u70 and v6 and not v5
    local pendingSubtitleText = if not u70 then
        if not u70 then "" else v4
    else
        if not v5 then if not u70 then "" else v4 else v19.pendingSubtitleText
    local u164 = React.useRef(nil)
    local useCallback = React.useCallback
    local v24 = {u124.onActivated}
    local u174 = useCallback(
        function() -- Line: 138; upvalues: u124 (val)
            u124.onActivated()
        end,
        v24
    )
    local u181 = a1.isWideMode == true

    if not FFlagAppChatUseActivationOnFocus then
        local u206 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
        local v25 = {u174, u181, u206}

        React.useEffect(
            function() -- Line: 159; upvalues: u181 (val), u206 (val), u164 (val), u174 (val)
                if u181 and u206 then
                    local u7 = u206.focusedGuiObject:subscribe(function(a1)
                        -- Line: 163
                        -- upvalues: u164 (upval), u174 (upval)
                        if u164.current and a1 == u164.current then
                            u174()
                        end
                    end)
                    return function() -- Line: 168; upvalues: u7 (val)
                        u7:unsubscribe()
                    end
                end

                return function() -- Line: 161
                end
            end,
            v25
        )
    else
        local useCallback_2 = React.useCallback
        local v26 = {a1.conversationId}

        useActivationOnFocus(
            u181,
            u164,
            u174,
            nil,
            useCallback_2(
                function() -- Line: 145; upvalues: a1 (val)
                    return a1.conversationId
                end,
                v26
            ),
            nil,
            conversationFocusActivationDelaySeconds
        )
    end

    local u219 = React.useRef(a1.fireImpressionEvent)
    local u223 = React.useRef(nil)
    u219.current = a1.fireImpressionEvent
    local useEffect_2 = React.useEffect
    local v27 = {a1.conversationId, u70, u3}

    useEffect_2(
        function()
            -- Line: 178
            -- upvalues: u219 (val), u70 (val), u223 (val), a1 (val), u3 (val)
            -- upvalues: normalizeConversationForTelemetry (upval)
            if u219.current ~= nil and u70 then
                if u223.current == a1.conversationId then
                    return
                end

                local v1 = u3.getConversation(a1.conversationId, false)

                if v1 == nil then
                    return
                end

                u223.current = a1.conversationId
                u219.current(normalizeConversationForTelemetry(v1))
            end
        end,
        v27
    )

    return {
        hasConversation = u70,
        conversationId = a1.conversationId,
        title = v3 or "",
        testId = v12,
        locatorTitle = v13,
        entryHeight = a1.entryHeight or 64,
        pagePaddingLeft = v14.left,
        pagePaddingRight = v14.right,
        timestampText = v18,
        subtitleText = pendingSubtitleText,
        showSubscriptionBadge = v21,
        showSquadButton = v22,
        showTimestamp = not v22,
        showUnread = v23,
        showBackground = if a1.showBackground == nil then
            not ChatPlacementContext.isPlacementInExperience(v15.chatPlacement) and not v16
        else
            a1.showBackground,
        squadLocation = v15.chatPlacement,
        participants = if v1 == nil then nil else v1.participants,
        rowRef = u164,
        onRowActivated = u174,
        onSquadActivated = u124.onSquadActivated,
    }
end