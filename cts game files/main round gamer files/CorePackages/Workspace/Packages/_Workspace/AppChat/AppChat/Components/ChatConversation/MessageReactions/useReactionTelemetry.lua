-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageReactions.useReactionTelemetry
-- Decompile time: 5.94 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local ChatConversationTelemetryEvents = require(script.Parent.Parent.ChatConversationTelemetryEvents)
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local Enums = require(AppChat.MessageData.Enums)
local GetConversationMessageStore = require(AppChat.Stores.GetConversationMessageStore)

require(script.Parent.ReactionTelemetryConstants)

local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local useRecipientIds = require(AppChat.Hooks.useRecipientIds)
local createTelemetryEmitter = require(AppChat.Telemetry.createTelemetryEmitter)

local function encodeJson(a1) -- Line: 28; upvalues: HttpService (val)
    local success, err = pcall(HttpService.JSONEncode, HttpService, a1)

    if success then
        return err
    end

    return nil
end

return function(a1, a2)
    -- Line: 34
    -- upvalues: React (val), ChatConversationTelemetryLayer (val), useRecipientIds (val)
    -- upvalues: useGetConversationFromId (val), HttpService (val), GetConversationMessageStore (val), Enums (val)
    -- upvalues: createTelemetryEmitter (val), ChatConversationTelemetryEvents (val)
    -- types: a1: string, a2: string
    local u6 = React.useContext(ChatConversationTelemetryLayer.Context)
    local v1 = useRecipientIds((useGetConversationFromId(a1)))
    local v2 = HttpService
    local success, err = pcall(HttpService.JSONEncode, v2, v1)
    local u22 = (if not success then nil else err) or "[]"

    return React.useCallback(
        function(a1, a2_2, a3, a4)
            -- Line: 39
            -- upvalues: GetConversationMessageStore (upval), a2 (val), HttpService (upval), Enums (upval), u22 (val)
            -- upvalues: createTelemetryEmitter (upval), u6 (val), ChatConversationTelemetryEvents (upval)
            -- types: a3: string?
            local v1 = GetConversationMessageStore(false).getMessage(a2, false)
            local sender_user_id = if not v1 then nil else v1.sender_user_id
            local v2 = {
                event_id = HttpService:GenerateGUID(false),
                event_type = a1,
                component = a2_2,
                emoji_id = a3,
                message_id = a2,
                message_sender_user_id = if not sender_user_id then nil else tostring(sender_user_id),
            }
            local v3 = false

            if v1 ~= nil then
                v3 = v1.visibility == Enums.MessageVisibility.Hidden
            end

            v2.is_locked = v3
            v2.recipient_ids = u22

            if not a4 then
                v3 = nil
            else
                local v4 = HttpService
                local success, err = pcall(HttpService.JSONEncode, v4, a4)
                v3 = if not success then nil else err
            end

            v2.extra_json = v3
            createTelemetryEmitter(u6).emit(ChatConversationTelemetryEvents.FriendsChatReaction, v2)
        end,
        {u6, a2, u22}
    )
end