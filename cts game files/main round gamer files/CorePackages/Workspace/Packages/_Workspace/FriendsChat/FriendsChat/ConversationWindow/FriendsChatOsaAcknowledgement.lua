-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.FriendsChatOsaAcknowledgement
-- Decompile time: 23.19 ms

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local AppChatNetworking = require(Parent.AppChatNetworking)
local GetConversationStore = require(Parent.AppChat.GetConversationStore)
local fetchConversationDetailsToSignals = require(Parent.AppChat.fetchConversationDetailsToSignals)
local useIsGuiInChatVisible = require(Parent.AppChat.useIsGuiInChatVisible)
local u43 = (require(Parent.ExpChatShared)).Logger:new(script.Name)
local u44 = {}
local u45 = {}
local u46 = {}
local u47 = {}

local function getSubmissionKey(a1) -- Line: 31; upvalues: Players (val); types: a1: string
    local LocalPlayer = Players.LocalPlayer
    return (("%*:%*"):format(if not LocalPlayer then 0 else LocalPlayer.UserId, a1))
end

local function isRetryable(a1) -- Line: 40
    if typeof(a1) ~= "table" then
        return true
    end

    local StatusCode = a1.StatusCode or a1.statusCode or a1.responseCode
    local v1 = true

    if StatusCode ~= nil then
        v1 = true

        if not (StatusCode <= 0) then
            v1 = true

            if StatusCode ~= 408 then
                v1 = true

                if StatusCode ~= 429 then
                    v1 = StatusCode >= 500
                end
            end
        end
    end

    return v1
end

local function markAcknowledged(a1)
    -- Line: 48
    -- upvalues: GetConversationStore (val), AppChatNetworking (val)
    -- types: a1: string
    local v1 = GetConversationStore(false)
    local v2 = v1.getConversation(a1, false)

    if v2
        and v2.osaAcknowledgementStatus
            ~= AppChatNetworking.Constants.OsaAcknowledgementStatusResponse.Acknowledged then
        local v3 = table.clone(v2)
        v3.osaAcknowledgementStatus = AppChatNetworking.Constants.OsaAcknowledgementStatusResponse.Acknowledged

        v1.upsertConversation(v3)
    end
end

return {
    useAcknowledgement = function(a1)
        -- Line: 63
        -- upvalues: React (val), Signals (val), GetConversationStore (val), SignalsReact (val), AppChatNetworking (val)
        -- upvalues: useIsGuiInChatVisible (val), Players (val), u44 (val), u47 (val), u46 (val), u45 (val)
        -- upvalues: markAcknowledged (val), fetchConversationDetailsToSignals (val), u43 (val)
        -- types: a1: table
        local useMemo = React.useMemo
        local v1 = {a1.conversationId}
        local v2 = SignalsReact.useSignalState(
            (useMemo(
                function() -- Line: 64; upvalues: Signals (upval), GetConversationStore (upval), a1 (val)
                    return Signals.createComputed(function(a1_2)
                        -- Line: 65
                        -- upvalues: GetConversationStore (upval), a1 (upval)
                        return GetConversationStore(a1_2).getConversation(a1.conversationId, a1_2)
                    end)
                end,
                v1
            ))
        )
        local u18 = false

        if v2 ~= nil then
            u18 = v2.osaAcknowledgementStatus
                == AppChatNetworking.Constants.OsaAcknowledgementStatusResponse.Unacknowledged
        end

        local source = if not v2 then nil else v2.source
        local u29 = useIsGuiInChatVisible(
            a1.guiObjectRef,
            {a1.guiObjectRef.current}
        )
        local v3, u34 = React.useState(0)
        local useEffect = React.useEffect
        local v4 = {a1.conversationId, a1.userId, u18, u29, source, v3}

        useEffect(
            function()
                -- Line: 79
                -- upvalues: a1 (val), Players (upval), u18 (val), u29 (val), u44 (upval), u47 (upval), u46 (upval)
                -- upvalues: u34 (val), u45 (upval), source (val), AppChatNetworking (upval), markAcknowledged (upval)
                -- upvalues: fetchConversationDetailsToSignals (upval), u43 (upval)
                local conversationId = a1.conversationId
                local LocalPlayer = Players.LocalPlayer
                local u14 = ("%*:%*"):format(if not LocalPlayer then 0 else LocalPlayer.UserId, conversationId)

                if conversationId ~= "" and u18 and u29 and not u44[u14] and not u47[u14] then
                    local u21 = false

                    local function scheduleRetry(a1)
                        -- Line: 93
                        -- upvalues: u46 (upval), u14 (val), u47 (upval), u21 (ref), u34 (upval)
                        local v1
                        local v2 = u46[u14] or 0

                        if typeof(a1) == "table" then
                            local StatusCode = a1.StatusCode
                                or a1.statusCode or a1.responseCode
                            v1 = true

                            if StatusCode ~= nil then
                                v1 = true

                                if not (StatusCode <= 0) then
                                    v1 = true

                                    if StatusCode ~= 408 then
                                        v1 = true

                                        if StatusCode ~= 429 then
                                            v1 = StatusCode >= 500
                                        end
                                    end
                                end
                            end
                        else
                            v1 = true
                        end

                        if v1 and not (v2 >= 4) then
                            task.delay(
                                2 ^ math.max(v2 - 1, 0) * 1,
                                function() -- Line: 100; upvalues: u21 (upval), u34 (upval)
                                    if not u21 then
                                        u34(function(a1) -- Line: 102
                                            return a1 + 1
                                        end)
                                    end
                                end
                            )
                            return
                        end

                        u47[u14] = true
                    end

                    local v1 = u45[u14]

                    if v1 then
                        v1:catch(scheduleRetry)
                        return function() -- Line: 111; upvalues: u21 (ref)
                            u21 = true
                        end
                    end

                    local u32 = source == "friends"
                    local v2 = AppChatNetworking.http.RecordModalSequenceResponse(
                        nil,
                        {
                            actionType = "record_has_seen",
                            modalSequence = "conversation_inline_top_modal",
                            modalVariant = "OsaContextCard",
                            conversationId = if not u32 then conversationId else nil,
                            friendId = if not u32 then nil else a1.userId,
                        }
                    )
                    u46[u14] = (u46[u14] or 0) + 1
                    u45[u14] = v2

                    ;(v2:andThen(function()
                        -- Line: 127
                        -- upvalues: u45 (upval), u14 (val), u46 (upval), u44 (upval), markAcknowledged (upval)
                        -- upvalues: conversationId (val), u32 (val), fetchConversationDetailsToSignals (upval)
                        -- upvalues: u43 (upval)
                        u45[u14] = nil
                        u46[u14] = nil
                        u44[u14] = true

                        markAcknowledged(conversationId)

                        if not u32 then
                            ((fetchConversationDetailsToSignals(conversationId)):andThen(function()
                                -- Line: 134
                                -- upvalues: markAcknowledged (upval), conversationId (upval)
                                markAcknowledged(conversationId)
                            end)):catch(function(a1) -- Line: 137; upvalues: u43 (upval)
                                u43:warning((("Failed to refresh conversation after Friends Chat OSA acknowledgement: %*"):format((tostring(a1)))))
                            end)
                        end
                    end)):catch(function(a1)
                        -- Line: 146
                        -- upvalues: u45 (upval), u14 (val), u43 (upval), scheduleRetry (val)
                        u45[u14] = nil
                        u43:error((("Failed to record Friends Chat OSA acknowledgement: %*"):format((tostring(a1)))))
                        scheduleRetry(a1)
                    end)

                    return function() -- Line: 151; upvalues: u21 (ref)
                        u21 = true
                    end
                end
            end,
            v4
        )
    end,
    hasSubmitted = function(a1) -- Line: 36; upvalues: u44 (val), Players (val); types: a1: string
        local LocalPlayer = Players.LocalPlayer
        return u44[("%*:%*"):format(if not LocalPlayer then 0 else LocalPlayer.UserId, a1)] == true
    end,
}