-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationRow.useConversationRowActivation
-- Decompile time: 14.72 ms

local HttpService = game:GetService("HttpService")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useNavigation = require(Parent.Navigation).useNavigation
local Constants = require(AppChat.Constants)
local Conversation = require(AppChat.Models.Conversation)
local EnumScreens = require(AppChat.EnumScreens)
local GetOverlayStore = require(AppChat.Stores.GetOverlayStore)
local OverlayTypes = require(AppChat.Stores.GetOverlayStore.OverlayTypes)
local RemovedConversation = require(AppChat.Conversations.Actions.RemovedConversation)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local getConversationConsentUpdate = require(script.Parent.getConversationConsentUpdate)
local FFlagAppChatEnableU13ChatOptIn = require(Parent.SharedFlags).FFlagAppChatEnableU13ChatOptIn
local FFlagFriendsChatEnableConversationConsent = require(Parent.SharedFlags).FFlagFriendsChatEnableConversationConsent
local normalizeConversationForTelemetry = require(script.Parent.normalizeConversationForTelemetry)

local function deriveModalVariant(a1, a2) -- Line: 56; upvalues: Constants (val); types: a1: boolean, a2: boolean
    if a1 then
        return Constants.OptInVariant.ChatOptInInfoCard
    end

    if a2 then
        return Constants.OptInVariant.OsaContextCard
    end

    return nil
end

local function deriveSquadModalVariant(a1, a2, a3)
    -- Line: 65
    -- upvalues: Constants (val), FFlagAppChatEnableU13ChatOptIn (val), Conversation (val)
    -- types: a1: boolean, a2: boolean, a3: string?
    if a1 then
        return Constants.OptInVariant.OsaContextCard
    end

    if FFlagAppChatEnableU13ChatOptIn and a2 and a3 == Conversation.Type.MULTI_USER_CONVERSATION then
        return Constants.OptInVariant.ChatOptInInfoCard
    end

    return nil
end

local function showOsaOverlay(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 83
    -- upvalues: GetOverlayStore (val), OverlayTypes (val), FFlagFriendsChatEnableConversationConsent (val)
    -- upvalues: getConversationConsentUpdate (val), GetConversationStore (val), Cryo (val), EnumScreens (val)
    -- upvalues: Conversation (val), RemovedConversation (val)
    -- types: a1: string, a2: string?, a3: string?, a4: string?, a5: function?, a6: function
    local u9 = GetOverlayStore(false)
    u9.showOverlay(
        OverlayTypes.GroupOSADialog,
        {
            conversationId = a1,
            impressionId = a2,
            modalVariant = a3,
            onJoin = function()
                -- Line: 98
                -- upvalues: FFlagFriendsChatEnableConversationConsent (upval), getConversationConsentUpdate (upval)
                -- upvalues: a3 (val), GetConversationStore (upval), a1 (val), Cryo (upval), u9 (val), a5 (val)
                -- upvalues: a7 (val), EnumScreens (upval)
                if FFlagFriendsChatEnableConversationConsent then
                    local v1 = getConversationConsentUpdate(a3)

                    if v1 then
                        local v2 = GetConversationStore(false).getConversation(a1, false)

                        if v2 then
                            local upsertConversation = (GetConversationStore(false)).upsertConversation
                            local join = Cryo.Dictionary.join
                            local v3 = {}
                            v3[v1.field] = v1.value

                            upsertConversation(join(v2, v3), false)
                        end
                    end
                end

                u9.dismissOverlay()

                if a5 then
                    a5(a1)
                    return
                end

                a7.navigate(
                    EnumScreens.ChatConversation,
                    {isNavigatedFromGroupOSAJoin = true, conversationId = a1}
                )
            end,
            onDecline = function()
                -- Line: 123
                -- upvalues: a1 (val), a4 (val), Conversation (upval), GetConversationStore (upval), a6 (val)
                -- upvalues: RemovedConversation (upval), u9 (val)
                if a1 and a4 == Conversation.Type.MULTI_USER_CONVERSATION then
                    GetConversationStore(false).removeConversation(a1)
                    a6(RemovedConversation(a1))
                end

                u9.dismissOverlay()
            end,
        }
    )
end

local function activateConversation(a1, a2, a3, a4, a5)
    -- Line: 133
    -- upvalues: Constants (val), HttpService (val), showOsaOverlay (val), normalizeConversationForTelemetry (val)
    -- types: a1: table, a3: function
    if not a1.hasConversation then
        return
    end

    local conversationId = a1.conversationId
    local v1 = a2.getConversation(conversationId, false)

    if v1 == nil then
        return
    end

    local shouldShowU13ChatOptIn = a1.shouldShowU13ChatOptIn
    local shouldShowOSA = a1.shouldShowOSA
    local ChatOptInInfoCard = if not shouldShowU13ChatOptIn then
        if not shouldShowOSA then nil else Constants.OptInVariant.OsaContextCard
    else
        Constants.OptInVariant.ChatOptInInfoCard

    if ChatOptInInfoCard then
        showOsaOverlay(
            conversationId,
            HttpService:GenerateGUID(false),
            ChatOptInInfoCard,
            a1.conversationType,
            if not a1.onActivated then
                nil
            else
                function(a1_2) -- Line: 161; upvalues: a2 (val), a1 (val); types: a1_2: string
                    local v1 = a2.getConversation(a1_2, false)

                    if v1 then
                        a1.onActivated(v1)
                    end
                end,
            a3,
            a4
        )
    elseif a1.onActivated then
        a1.onActivated(v1)
    end

    if a1.fireClickEvent then
        a1.fireClickEvent(normalizeConversationForTelemetry(v1), a5, nil)
    end
end

local function activateSquad(a1, a2, a3, a4, a5)
    -- Line: 180
    -- upvalues: Constants (val), FFlagAppChatEnableU13ChatOptIn (val), Conversation (val), HttpService (val)
    -- upvalues: showOsaOverlay (val)
    -- types: a1: table, a2: string, a3: boolean, a4: function
    local conversationId = if not a3 then a2 else a1.conversationId

    if not a1.hasConversation then
        if a1.onSquadJoinButtonActivated then
            a1.onSquadJoinButtonActivated(conversationId)
        end

        return
    end

    local shouldShowOSA = a1.shouldShowOSA
    local shouldShowU13ChatOptIn = a1.shouldShowU13ChatOptIn
    local conversationType = a1.conversationType
    local OsaContextCard = if not shouldShowOSA then
        if not FFlagAppChatEnableU13ChatOptIn then
            nil
        else
            if not shouldShowU13ChatOptIn then
                nil
            else
                if conversationType ~= Conversation.Type.MULTI_USER_CONVERSATION then
                    nil
                else
                    Constants.OptInVariant.ChatOptInInfoCard
    else
        Constants.OptInVariant.OsaContextCard

    if OsaContextCard then
        showOsaOverlay(conversationId, HttpService:GenerateGUID(false), OsaContextCard, a1.conversationType, a1.onSquadJoinButtonActivated, a4, a5)
        return
    end

    if a1.onSquadJoinButtonActivated then
        a1.onSquadJoinButtonActivated(conversationId)
    end
end

return function(a1)
    -- Line: 216
    -- upvalues: React (val), useNavigation (val), useDispatch (val), GetConversationStore (val)
    -- upvalues: activateConversation (val), activateSquad (val)
    local getCurrentOptions = a1.getCurrentOptions
    local conversationId = a1.conversationId
    local hasConversation = a1.hasConversation
    local shouldShowOSA = a1.shouldShowOSA
    local shouldShowU13ChatOptIn = a1.shouldShowU13ChatOptIn
    local conversationType = a1.conversationType
    local onActivated = a1.onActivated
    local onSquadJoinButtonActivated = a1.onSquadJoinButtonActivated
    local fireClickEvent = a1.fireClickEvent
    local telemetry = a1.telemetry
    local u14 = React.useRef(telemetry)
    u14.current = telemetry
    local u16 = useNavigation()
    local u18 = useDispatch()
    local u21 = GetConversationStore(false)
    local v1 = {
        hasConversation,
        conversationId,
        conversationType,
        shouldShowOSA,
        shouldShowU13ChatOptIn,
        onActivated,
        fireClickEvent,
        u18,
        u16,
        u21,
    }
    local v2 = React.useCallback(
        function()
            -- Line: 235
            -- upvalues: activateConversation (upval), conversationId (val), hasConversation (val), shouldShowOSA (val)
            -- upvalues: shouldShowU13ChatOptIn (val), conversationType (val), onActivated (val), fireClickEvent (val)
            -- upvalues: u21 (val), u18 (val), u16 (val), u14 (val)
            activateConversation(
                {
                    conversationId = conversationId,
                    hasConversation = hasConversation,
                    shouldShowOSA = shouldShowOSA,
                    shouldShowU13ChatOptIn = shouldShowU13ChatOptIn,
                    conversationType = conversationType,
                    onActivated = onActivated,
                    fireClickEvent = fireClickEvent,
                },
                u21,
                u18,
                u16,
                u14.current
            )
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v3 = {
        hasConversation,
        conversationId,
        conversationType,
        shouldShowOSA,
        shouldShowU13ChatOptIn,
        onSquadJoinButtonActivated,
        u18,
        u16,
        u21.getConversation,
    }
    local v4 = useCallback_2(
        function(a1)
            -- Line: 261
            -- upvalues: activateSquad (upval), conversationId (val), hasConversation (val), shouldShowOSA (val)
            -- upvalues: shouldShowU13ChatOptIn (val), conversationType (val), onSquadJoinButtonActivated (val)
            -- upvalues: u18 (val), u16 (val)
            -- types: a1: string
            activateSquad(
                {
                    conversationId = conversationId,
                    hasConversation = hasConversation,
                    shouldShowOSA = shouldShowOSA,
                    shouldShowU13ChatOptIn = shouldShowU13ChatOptIn,
                    conversationType = conversationType,
                    onSquadJoinButtonActivated = onSquadJoinButtonActivated,
                },
                a1,
                false,
                u18,
                u16
            )
        end,
        v3
    )
    local v5 = {u18, u16, u21, getCurrentOptions}
    v1 = React.useCallback(
        function()
            -- Line: 285
            -- upvalues: getCurrentOptions (val), activateConversation (upval), u21 (val), u18 (val), u16 (val)
            -- upvalues: u14 (val)
            if getCurrentOptions == nil then
                return
            end

            activateConversation(getCurrentOptions(), u21, u18, u16, u14.current)
        end,
        v5
    )
    local v6 = {u18, u16, getCurrentOptions}
    v3 = React.useCallback(
        function(a1)
            -- Line: 300
            -- upvalues: getCurrentOptions (val), activateSquad (upval), u18 (val), u16 (val)
            -- types: a1: string
            if getCurrentOptions == nil then
                return
            end

            activateSquad(getCurrentOptions(), a1, true, u18, u16)
        end,
        v6
    )

    if getCurrentOptions ~= nil then
        return {onActivated = v1, onSquadActivated = v3}
    end

    return {onActivated = v2, onSquadActivated = v4}
end