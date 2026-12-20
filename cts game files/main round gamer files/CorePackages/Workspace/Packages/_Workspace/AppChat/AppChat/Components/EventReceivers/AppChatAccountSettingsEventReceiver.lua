-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.AppChatAccountSettingsEventReceiver
-- Decompile time: 8.98 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local LoginStatus = require(Parent.RobloxAppEnums).LoginStatus
local FFlagUseSignalsForAuthenticationStatus = require(Parent.SharedFlags).FFlagUseSignalsForAuthenticationStatus
local GetAuthenticationStatusStore = if not FFlagUseSignalsForAuthenticationStatus then
    nil
else
    require(Parent.AuthenticationStatus).GetAuthenticationStatusStore
local fetchChatMetadata = require(AppChat.Conversations.Thunks.fetchChatMetadata)
local useIsAppLoaded = require(AppChat.Hooks.useIsAppLoaded)
local useKeybind = require(AppChat.App.Hooks.useKeybind)
local usePrevious = require(Parent.RoactUtils).Hooks.usePrevious
local useIsChatEnabled = require(AppChat.Hooks.useIsChatEnabled)
local reloadAllMessages = require(AppChat.Conversations.Thunks.reloadAllMessages)
local getDeepValue2 = require(AppChat.Utils.getDeepValue2)
local GetFriendsChatSettingsStore = require(AppChat.Stores.GetFriendsChatSettingsStore)
local FFlagAppChatUseSignalsForChatSettings = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)
local AppChatNetworking = require(Parent.AppChatNetworking)
local DismissedAllConversationModalsForSequence = require(AppChat.Conversations.Actions.DismissedAllConversationModalsForSequence)
local useIsAppChatVisible = require(AppChat.App.Hooks.useIsAppChatVisible)
local getFFlagDebugAppChat = require(AppChat.Flags.getFFlagDebugAppChat)
local FFlagEnableAEGIS2AppChatConversationBanner = require(Parent.SharedFlags).FFlagEnableAEGIS2AppChatConversationBanner
local FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace = require(Parent.SharedFlags).FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace
local u115 = (require(AppChat.Logger)):new(script.Name)

return function(a1)
    -- Line: 45
    -- upvalues: useDispatch (val), useIsAppLoaded (val), FFlagUseSignalsForAuthenticationStatus (val)
    -- upvalues: useSignalState (val), GetAuthenticationStatusStore (val), LoginStatus (val), useSelector (val)
    -- upvalues: getFFlagDebugAppChat (val), useKeybind (val), u115 (val), React (val), fetchChatMetadata (val)
    -- upvalues: useIsAppChatVisible (val), useIsChatEnabled (val), FFlagAppChatUseSignalsForChatSettings (val)
    -- upvalues: GetFriendsChatSettingsStore (val), getDeepValue2 (val), usePrevious (val), reloadAllMessages (val)
    -- upvalues: RealtimeDelivery (val), AppChatNetworking (val), FFlagEnableAEGIS2AppChatConversationBanner (val)
    -- upvalues: DismissedAllConversationModalsForSequence (val), FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace (val)
    -- types: a1: table
    local v1
    local u2 = useDispatch()
    local u4 = useIsAppLoaded()
    local u15 = if not FFlagUseSignalsForAuthenticationStatus then
        useSelector(function(a1) -- Line: 50; upvalues: LoginStatus (upval)
            return a1.AuthenticationStatus
                and a1.AuthenticationStatus.status == LoginStatus.LOGGED_IN
        end)
    else
        (useSignalState(GetAuthenticationStatusStore(false).getStatus)) == LoginStatus.LOGGED_IN

    if getFFlagDebugAppChat() then
        v1 = {keyCode = Enum.KeyCode.G, modifierKey = Enum.ModifierKey.Ctrl}
        local v2 = {u2}

        useKeybind(
            v1,
            function() -- Line: 55; upvalues: u115 (upval), u2 (val)
                u115:debug("Ctrl + G pressed, toggling group chat enabled")
                u2({type = "Debug_GroupChatEnabledToggled"})
            end,
            v2
        )
    end

    local v3 = {u2}
    local u37 = React.useCallback(
        function() -- Line: 63; upvalues: u2 (val), fetchChatMetadata (upval), u115 (upval)
            (u2((fetchChatMetadata()))):andThen(function(a1) -- Line: 64; upvalues: u115 (upval)
                u115:info("Finished fetching chat metadata. Determined isChatEnabled as {}", a1)
            end)
        end,
        v3
    )
    v1 = useIsAppChatVisible()
    local useEffect = React.useEffect
    local v4 = {u37, u4, a1.isInExperience, u15}

    useEffect(
        function() -- Line: 71; upvalues: a1 (val), u15 (val), u4 (val), u115 (upval), u37 (val)
            if if a1.isInExperience then not u4 else u15 and not u4 then
                u115:info("App is not loaded, fetching chat metadata")
                u37()
            end
        end,
        v4
    )

    local u59 = useIsChatEnabled()
    local u69 = if not FFlagAppChatUseSignalsForChatSettings then
        useSelector(function(a1) -- Line: 81; upvalues: getDeepValue2 (upval)
            return getDeepValue2(a1, "ChatAppReducer.ChatSettings.chatUserMessagesEnabled")
        end)
    else
        useSignalState(GetFriendsChatSettingsStore(false).getChatUserMessagesEnabled)
    local u73 = usePrevious(u69)
    local v5 = {u2, u59, u73, u69}

    React.useEffect(
        function()
            -- Line: 86
            -- upvalues: u59 (val), u73 (val), u69 (val), u115 (upval), u2 (val), reloadAllMessages (upval)
            if u59 and u73 ~= nil and u73 ~= u69 then
                u115:info("Chat messages eligibility changed, reloading all messages")

                ;(u2((reloadAllMessages()))):catch(function(a1) -- Line: 93; upvalues: u115 (upval)
                    u115:warn("Failed to reload all messages after chat user messages eligibility change", a1)
                end)
            end
        end,
        v5
    )

    local v6 = {u37, u2}
    RealtimeDelivery.useRealtimeNamespace(
        "UserSettingsChanged",
        function(a1) -- Line: 99; upvalues: u115 (upval), u2 (val), reloadAllMessages (upval), u37 (val)
            if a1.SettingsChanged then
                local v1 = table.find(a1.SettingsChanged, "WhoCanUsePartyChatWithMe")

                if v1 then
                    u115:info("Received privacy setting notification, reloading all messages")

                    ;(u2((reloadAllMessages()))):catch(function(a1) -- Line: 105; upvalues: u115 (upval)
                        u115:warn("Failed to reload all messages after party setting change", a1)
                    end)
                end

                if table.find(a1.SettingsChanged, "WhoCanPartyWithMe")
                    or table.find(a1.SettingsChanged, "WhoCanUsePartyVoiceWithMe")
                    or v1 then
                    u115:info("Received privacy setting notification, fetching chat metadata")
                    u37()
                end
            end
        end,
        v6
    )

    v6 = {u37}
    RealtimeDelivery.useRealtimeConnectionStateChanged(
        "UserSettingsChanged",
        function(a1, a2) -- Line: 121; upvalues: u115 (upval), u37 (val)
            if a1 == Enum.ConnectionState.Connected and a2 then
                u115:info("Reconnected to UserSettingsChanged, fetching chat metadata")
                u37()
            end
        end,
        v6
    )

    local function u101(a1)
        -- Line: 128
        -- upvalues: u2 (val), AppChatNetworking (upval), u115 (upval)
        -- upvalues: FFlagEnableAEGIS2AppChatConversationBanner (upval)
        -- upvalues: DismissedAllConversationModalsForSequence (upval)
        -- types: a1: boolean
        (u2((AppChatNetworking.rodux.GetChatLandingModal.API(a1)))):catch(function(a1)
            -- Line: 129
            -- upvalues: u115 (upval)
            u115:warning("Error in GetChatLandingModal request. Error: {}", (tostring(a1)))
        end)

        if FFlagEnableAEGIS2AppChatConversationBanner then
            u2(DismissedAllConversationModalsForSequence(AppChatNetworking.Constants.ModalSequence.ConversationBottomModal))
        end
    end

    local useRealtimeNamespace_2 = RealtimeDelivery.useRealtimeNamespace
    v5 = FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace
    local v7 = {u37, u4, a1.isInExperience, v1}

    useRealtimeNamespace_2(
        v5,
        function(a1_2)
            -- Line: 143
            -- upvalues: u115 (upval), FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace (upval), u4 (val), u101 (val)
            -- upvalues: a1 (val), u37 (val)
            u115:info("Received Realtime: {}", FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace)

            if not u4 then
                return
            end

            u101(a1.isInExperience)
            u37()
        end,
        v7
    )

    local useRealtimeConnectionStateChanged_2 = RealtimeDelivery.useRealtimeConnectionStateChanged
    v5 = FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace
    v7 = {u37, u4, a1.isInExperience, v1}

    useRealtimeConnectionStateChanged_2(
        v5,
        function(a1_2, a2)
            -- Line: 155
            -- upvalues: u115 (upval), FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace (upval), u4 (val), u101 (val)
            -- upvalues: a1 (val), u37 (val)
            u115:info("Reconnected to Realtime: {}, hasMissedEvents: {}", FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace, (tostring(a2)))

            if a1_2 == Enum.ConnectionState.Connected and a2 and u4 then
                u101(a1.isInExperience)
                u37()
            end
        end,
        v7
    )

    return nil
end