-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRow.useConversationRowBindingPresentation
-- Decompile time: 20.07 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local UserProfiles = require(Parent.UserProfiles)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)
local useThemeBackground = require(Parent.ThemeBackground).useThemeBackground
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local GetConversationViewModelStore = require(AppChat.Stores.GetConversationViewModelStore)
local FFlagEnableBlackbirdCheck = require(Parent.SharedFlags).FFlagEnableBlackbirdCheck
local FFlagAppChatUseActivationOnFocus = require(Parent.SharedFlags).FFlagAppChatUseActivationOnFocus
local conversationFocusActivationDelaySeconds = require(AppChat.Flags.conversationFocusActivationDelaySeconds)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local FFlagAppChatUseBindingConversationFacePile = require(AppChat.Flags.FFlagAppChatUseBindingConversationFacePile)
local getOtherParticipants = require(AppChat.Conversations.getOtherParticipants)
local useActivationOnFocus = require(Parent.FocusNavigationUtils).useActivationOnFocus
local useConversationRowActivation = require(script.Parent.useConversationRowActivation)
local useRelativeTimestampSignalBinding = require(script.Parent.useRelativeTimestampSignalBinding)
local normalizeConversationForTelemetry = require(script.Parent.normalizeConversationForTelemetry)

local function useSubscriptionBadgeVisibility(a1, a2)
    -- Line: 74
    -- upvalues: React (val), UserProfiles (val), FFlagEnableBlackbirdCheck (val)
    -- upvalues: FFlagAppChatUseBindingConversationFacePile (val), Signals (val), getOtherParticipants (val)
    local v1, u6 = React.useBinding(false)
    local u11 = UserProfiles.Stores.UserProfileStore.get()
    local v2 = {a2, a1, u6, u11}

    React.useLayoutEffect(
        function()
            -- Line: 81
            -- upvalues: FFlagEnableBlackbirdCheck (upval), FFlagAppChatUseBindingConversationFacePile (upval)
            -- upvalues: Signals (upval), a1 (val), a2 (val), getOtherParticipants (upval), u11 (val), u6 (val)
            if FFlagEnableBlackbirdCheck and FFlagAppChatUseBindingConversationFacePile then
                local u2 = nil
                local u3 = nil
                local u4 = false

                return (Signals.createEffect(function(a1_2)
                    -- Line: 90
                    -- upvalues: a1 (upval), a2 (upval), getOtherParticipants (upval), u2 (ref), u3 (ref), u11 (upval)
                    -- upvalues: u4 (ref), u6 (upval)
                    local v1 = a1(a1_2)
                    local v2 = a2.getConversation(v1.id, a1_2)
                    local v3 = v1.presentationSignal(a1_2)
                    local v4 = getOtherParticipants(v2, v3.localUserId)
                    local v5 = if v2 == nil or v2.type ~= "one_to_one" or #v4 ~= 1 then
                        nil
                    else
                        tostring(v4[1])

                    if v5 ~= u2 then
                        u2 = v5
                        u3 = if v5 == nil then nil else u11.fetchNamesByUserIds({v5})
                    end

                    local v6 = false

                    if u3 ~= nil then
                        local success, err = pcall(u3, a1_2)

                        if success and err.status == "success" then
                            local v7 = #err.data

                            if v7 > 0 then
                                v7 = err.data[1]
                                local v8 = false

                                if v7.getHasRobloxSubscription ~= nil then
                                    v8 = v7.getHasRobloxSubscription(a1_2) == true
                                end

                                v6 = v8
                            end
                        end
                    end

                    if v6 ~= u4 then
                        u4 = v6
                        u6(v6)
                    end
                end))
            end
        end,
        v2
    )

    return v1
end

return function(a1)
    -- Line: 126
    -- upvalues: GetConversationStore (val), GetConversationViewModelStore (val), useLocalization (val), React (val)
    -- upvalues: Signals (val), FFlagDebugAppChatEnableDomLocators (val), SignalsReact (val)
    -- upvalues: useRelativeTimestampSignalBinding (val), useSubscriptionBadgeVisibility (val), useChatPagePadding (val)
    -- upvalues: ChatPlacementContext (val), useThemeBackground (val), useTelemetry (val)
    -- upvalues: ChatLandingTelemetryLayer (val), useConversationRowActivation (val)
    -- upvalues: FFlagAppChatUseActivationOnFocus (val), useActivationOnFocus (val)
    -- upvalues: conversationFocusActivationDelaySeconds (val), ReactFocusNavigation (val)
    -- upvalues: normalizeConversationForTelemetry (val)
    -- types: a1: table
    local v1
    local u3 = GetConversationStore(false)
    local u6 = GetConversationViewModelStore(false)
    local pendingSubtitleText = useLocalization({pendingSubtitleText = "Feature.Chat.Message.MessageUnavailable"}).pendingSubtitleText
    local useMemo = React.useMemo
    local v2 = {u6, a1.itemSignal}
    local v3 = useMemo(
        function()
            -- Line: 137
            -- upvalues: a1 (val), Signals (upval), u6 (val), FFlagDebugAppChatEnableDomLocators (upval)
            return {
                conversationId = Signals.createComputed(function(a1_2) -- Line: 138; upvalues: a1 (upval)
                    return a1.itemSignal(a1_2).id
                end),
                presentation = Signals.createComputed(function(a1_2) -- Line: 144; upvalues: a1 (upval)
                    return a1.itemSignal(a1_2).presentationSignal(a1_2)
                end),
                hasConversation = Signals.createComputed(function(a1_2) -- Line: 147; upvalues: u6 (upval), a1 (upval)
                    return u6.getTitle(a1.itemSignal(a1_2).id)(a1_2) ~= nil
                end),
                shouldShowOSA = Signals.createComputed(function(a1_2) -- Line: 150; upvalues: u6 (upval), a1 (upval)
                    return u6.getShouldShowOSA(a1.itemSignal(a1_2).id)(a1_2)
                end),
                shouldShowU13ChatOptIn = Signals.createComputed(function(a1_2) -- Line: 153; upvalues: u6 (upval), a1 (upval)
                    return u6.getShouldShowU13ChatOptIn(a1.itemSignal(a1_2).id)(a1_2)
                end),
                conversationType = Signals.createComputed(function(a1_2) -- Line: 156; upvalues: u6 (upval), a1 (upval)
                    return u6.getConversationType(a1.itemSignal(a1_2).id)(a1_2)
                end),
                testId = Signals.createComputed(function(a1_2)
                    -- Line: 159
                    -- upvalues: FFlagDebugAppChatEnableDomLocators (upval), u6 (upval), a1 (upval)
                    if FFlagDebugAppChatEnableDomLocators then
                        return (u6.getTestId(a1.itemSignal(a1_2).id)(a1_2))
                    end

                    return nil
                end),
                locatorTitle = Signals.createComputed(function(a1_2)
                    -- Line: 164
                    -- upvalues: FFlagDebugAppChatEnableDomLocators (upval), u6 (upval), a1 (upval)
                    if FFlagDebugAppChatEnableDomLocators then
                        return (u6.getLocatorTitle(a1.itemSignal(a1_2).id)(a1_2))
                    end

                    return nil
                end),
                showSquadButton = Signals.createComputed(function(a1_2) -- Line: 169; upvalues: a1 (upval), u6 (upval)
                    local v1 = a1.itemSignal(a1_2)
                    local v2 = false

                    if (v1.presentationSignal(a1_2)).isSquadEnabled == true then
                        v2 = false

                        if u6.getTitle(v1.id)(a1_2) ~= nil then
                            v2 = u6.getHasGroupUp(v1.id)(a1_2) == true
                        end
                    end

                    return v2
                end),
            }
        end,
        v2
    )
    local v4 = SignalsReact.useSignalState(v3.presentation)
    v2 = SignalsReact.useSignalState(v3.hasConversation)
    local v5 = SignalsReact.useSignalState(v3.shouldShowOSA)
    local v6 = SignalsReact.useSignalState(v3.shouldShowU13ChatOptIn)
    local v7 = SignalsReact.useSignalState(v3.conversationType)
    local v8 = SignalsReact.useSignalState(v3.testId)
    local v9 = SignalsReact.useSignalState(v3.locatorTitle)
    local v10 = SignalsReact.useSignalState(v3.showSquadButton)
    local v11 = {u6}
    local u55 = React.useCallback(
        function(a1, a2) -- Line: 193; upvalues: u6 (val)
            return u6.getTitle(a1.id)(a2) or ""
        end,
        v11
    )
    local v12 = {u6, pendingSubtitleText}
    local u62 = React.useCallback(
        function(a1, a2) -- Line: 196; upvalues: u6 (val), pendingSubtitleText (val)
            local v1 = u6.getTitle(a1.id)
            local v2 = u6.getIsSubtitlePending(a1.id)

            if v1(a2) == nil then
                return ""
            end

            if v2(a2) then
                return pendingSubtitleText
            end

            return u6.getSubtitle(a1.id)(a2) or ""
        end,
        v12
    )
    local v13 = {u6}
    local u68 = React.useCallback(
        function(a1, a2) -- Line: 207; upvalues: u6 (val)
            local v1 = false

            if u6.getTitle(a1.id)(a2) ~= nil then
                v1 = false

                if u6.getHasUnreadMessages(a1.id)(a2) == true then
                    v1 = not u6.getIsSubtitlePending(a1.id)(a2)
                end
            end

            return v1
        end,
        v13
    )
    local v14 = {u6}
    v12 = React.useCallback(
        function(a1, a2) -- Line: 212; upvalues: u6 (val)
            return u6.getUnixTime(a1.id)(a2)
        end,
        v14
    )
    local u79 = React.useCallback(
        function(a1) -- Line: 215
            return a1.id
        end,
        {}
    )
    v14 = SignalsReact.useSignalBinding(function(a1_2) -- Line: 218; upvalues: u55 (val), a1 (val)
        return u55(a1.itemSignal(a1_2), a1_2)
    end)
    local v15 = SignalsReact.useSignalBinding(function(a1_2) -- Line: 221; upvalues: u62 (val), a1 (val)
        return u62(a1.itemSignal(a1_2), a1_2)
    end)
    local v16 = SignalsReact.useSignalBinding(function(a1_2) -- Line: 224; upvalues: u68 (val), a1 (val)
        return u68(a1.itemSignal(a1_2), a1_2)
    end)
    local v17 = useRelativeTimestampSignalBinding(a1.itemSignal, v12)
    local v18 = useSubscriptionBadgeVisibility(a1.itemSignal, u3)
    local v19 = SignalsReact.useSignalBinding(function(a1_2) -- Line: 230; upvalues: u79 (val), a1 (val)
        return u79(a1.itemSignal(a1_2))
    end)
    local v20 = useChatPagePadding()
    local v21 = ChatPlacementContext.useChatPlacementContext()
    local v22 = useThemeBackground() ~= nil
    local v23 = useTelemetry(ChatLandingTelemetryLayer.Context)
    local useCallback_5 = React.useCallback
    local v24 = {u6, a1.itemSignal}
    local v25 = useCallback_5(
        function() -- Line: 238; upvalues: a1 (val), u6 (val)
            local v1 = a1.itemSignal(false)
            local id = v1.id
            local v2 = v1.presentationSignal(false)

            return {
                conversationId = id,
                hasConversation = u6.getTitle(id)(false) ~= nil,
                shouldShowOSA = u6.getShouldShowOSA(id)(false),
                shouldShowU13ChatOptIn = u6.getShouldShowU13ChatOptIn(id)(false),
                conversationType = u6.getConversationType(id)(false),
                onActivated = v2.onActivated,
                onSquadJoinButtonActivated = v2.onSquadJoinButtonActivated,
                fireClickEvent = v2.fireClickEvent,
            }
        end,
        v24
    )
    local v26 = useConversationRowActivation({
        conversationId = v3.conversationId(false),
        hasConversation = v2,
        shouldShowOSA = v5,
        shouldShowU13ChatOptIn = v6,
        conversationType = v7,
        onActivated = v4.onActivated,
        onSquadJoinButtonActivated = v4.onSquadJoinButtonActivated,
        fireClickEvent = v4.fireClickEvent,
        telemetry = v23,
        getCurrentOptions = v25,
    })
    local u145 = React.useRef(nil)
    local onActivated = v26.onActivated
    local u149 = v4.isWideMode == true

    if not FFlagAppChatUseActivationOnFocus then
        local u174 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
        v1 = {onActivated, u149, u174, u145}

        React.useEffect(
            function() -- Line: 285; upvalues: u149 (val), u174 (val), u145 (val), onActivated (val)
                if u149 and u174 then
                    local u7 = u174.focusedGuiObject:subscribe(function(a1)
                        -- Line: 289
                        -- upvalues: u145 (upval), onActivated (upval)
                        if u145.current and a1 == u145.current then
                            onActivated()
                        end
                    end)
                    return function() -- Line: 294; upvalues: u7 (val)
                        u7:unsubscribe()
                    end
                end

                return function() -- Line: 287
                end
            end,
            v1
        )
    else
        local useCallback_6 = React.useCallback
        local v27 = {a1.itemSignal}

        useActivationOnFocus(
            u149,
            u145,
            onActivated,
            nil,
            useCallback_6(
                function() -- Line: 271; upvalues: a1 (val)
                    return a1.itemSignal(false).id
                end,
                v27
            ),
            nil,
            conversationFocusActivationDelaySeconds
        )
    end

    local u187 = React.useRef(nil)
    local useEffect_2 = React.useEffect
    v1 = {u3, a1.itemSignal}

    useEffect_2(
        function()
            -- Line: 301
            -- upvalues: Signals (upval), a1 (val), u187 (val), u3 (val), normalizeConversationForTelemetry (upval)
            return Signals.createEffect(function(a1_2)
                -- Line: 302
                -- upvalues: a1 (upval), u187 (upval), u3 (upval), normalizeConversationForTelemetry (upval)
                local v1 = a1.itemSignal(a1_2)
                local fireImpressionEvent = v1.presentationSignal(a1_2).fireImpressionEvent

                if fireImpressionEvent ~= nil and u187.current ~= v1.id then
                    local v2 = u3.getConversation(v1.id, a1_2)

                    if v2 == nil then
                        return
                    end

                    u187.current = v1.id
                    fireImpressionEvent(normalizeConversationForTelemetry(v2))
                end
            end)
        end,
        v1
    )

    return {
        hasConversation = v2,
        title = v14,
        testId = v8,
        locatorTitle = v9,
        entryHeight = v4.entryHeight or 64,
        pagePaddingLeft = v20.left,
        pagePaddingRight = v20.right,
        timestampText = v17,
        subtitleText = v15,
        showSubscriptionBadge = v18,
        showSquadButton = v10,
        showTimestamp = not v10,
        showUnread = v16,
        squadLocation = v21.chatPlacement,
        rowRef = u145,
        onRowActivated = onActivated,
        onSquadActivated = v26.onSquadActivated,
        showBackground = if v4.showBackground == nil then
            not ChatPlacementContext.isPlacementInExperience(v21.chatPlacement) and not v22
        else
            v4.showBackground,
        debugCellValue = if not v4.isDebugEnabled then nil else v19,
    }
end