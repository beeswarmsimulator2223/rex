-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useRecordModalSeenWithDelay
-- Decompile time: 6.00 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local LuauPolyfill = require(Parent.LuauPolyfill)
local clearTimeout = LuauPolyfill.clearTimeout
local setTimeout = LuauPolyfill.setTimeout
local StatusCodes = require(Parent.Http).StatusCodes
local Logger = require(AppChat.Logger)
local useRecordModalSequenceResponseForConversation = require(AppChat.Hooks.useRecordModalSequenceResponseForConversation)

return function(a1)
    -- Line: 24
    -- upvalues: useDispatch (val), React (val), useRecordModalSequenceResponseForConversation (val)
    -- upvalues: AppChatNetworking (val), StatusCodes (val), Logger (val), setTimeout (val), clearTimeout (val)
    -- types: a1: table
    local u2 = useDispatch()
    local v1, u7 = React.useState(false)
    local u10 = useRecordModalSequenceResponseForConversation(a1.conversationId)
    local useEffect = React.useEffect
    local v2 = {a1.modalSequence, a1.modalId, a1.conversationId, a1.modalVariant}

    useEffect(
        function() -- Line: 30; upvalues: u7 (val)
            u7(false)
        end,
        v2
    )

    local canRecordAction = a1.canRecordAction

    if canRecordAction then
        canRecordAction = not v1

        if canRecordAction then
            canRecordAction = a1.actionToRecord

            if canRecordAction then
                canRecordAction = a1.modalSequence

                if canRecordAction then
                    canRecordAction = a1.modalId

                    if not canRecordAction then
                        canRecordAction = a1.modalVariant
                    end
                end
            end
        end
    end

    local useCallback = React.useCallback
    local v3 = {
        u2,
        a1.actionToRecord,
        a1.modalId,
        a1.modalSequence,
        a1.conversationId,
        u10,
    }
    local u40 = useCallback(
        function()
            -- Line: 47
            -- upvalues: a1 (val), u10 (val), u2 (val), AppChatNetworking (upval), StatusCodes (upval), u7 (val)
            -- upvalues: Logger (upval)
            local actionToRecord = a1.actionToRecord
            ;((if not a1.conversationId then u2(AppChatNetworking.rodux.RecordModalSequenceResponse.API(actionToRecord, a1.modalSequence, a1.modalId)) else u10(actionToRecord, a1.modalSequence, a1.modalId, a1.modalVariant)):andThen(function(a1)
                -- Line: 65
                -- upvalues: StatusCodes (upval), u7 (upval)
                if a1 and a1.responseCode == StatusCodes.OK then
                    u7(true)
                end
            end)):catch(function(a1_2) -- Line: 70; upvalues: Logger (upval), a1 (upval)
                Logger:warning((("Error in %* %* -> RecordModalSequenceResponse seen: %*"):format(a1.modalSequence, a1.modalId, (tostring(a1_2)))))
            end)
        end,
        v3
    )
    local useEffect_2 = React.useEffect
    local v4 = {a1.delayMs, u40, canRecordAction}

    useEffect_2(
        function()
            -- Line: 88
            -- upvalues: canRecordAction (val), a1 (val), setTimeout (upval), u40 (val), clearTimeout (upval)
            local u12 = nil

            if canRecordAction then
                if not a1.delayMs or not (0 < a1.delayMs) then
                    u40()
                else
                    u12 = setTimeout(u40, a1.delayMs)
                end
            end

            return function() -- Line: 97; upvalues: u12 (ref), clearTimeout (upval)
                if u12 then
                    clearTimeout(u12)
                end
            end
        end,
        v4
    )
end