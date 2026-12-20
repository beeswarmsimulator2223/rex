-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useIsCallButtonEligible
-- Decompile time: 31.03 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local fetchConversationDetailsToSignals = require(AppChat.Stores.Networking.fetchConversationDetailsToSignals)
local ConversationRoduxSeed = require(AppChat.Utils.ConversationRoduxSeed)
local Logger = require(AppChat.Logger)
local FFlagFriendsCallingClientGate_DEV = require(Parent.SharedFlags).FFlagFriendsCallingClientGate_DEV

return function(a1)
    -- Line: 16
    -- upvalues: FFlagFriendsCallingClientGate_DEV (val), React (val), Signals (val), GetConversationStore (val)
    -- upvalues: ConversationChannels (val), ConversationRoduxSeed (val), SignalsReact (val)
    -- upvalues: fetchConversationDetailsToSignals (val), Logger (val)
    -- types: a1: string?
    if not FFlagFriendsCallingClientGate_DEV then
        return false
    end

    local v1 = {a1 or false}
    local v2 = React.useMemo(
        function()
            -- Line: 25
            -- upvalues: Signals (upval), a1 (val), GetConversationStore (upval), ConversationChannels (upval)
            return Signals.createComputed(function(a1_2)
                -- Line: 26
                -- upvalues: a1 (upval), GetConversationStore (upval), ConversationChannels (upval)
                local v1

                if a1 == nil then
                    return false
                end

                local v2 = GetConversationStore(false).getConversation(a1, a1_2)

                if (if v2 == nil then nil else if v2.id ~= a1 then nil else v2) == nil then
                    return false
                end

                return v1.callButtonEligibility
                    == ConversationChannels.CallButtonEligibility.Eligible
            end)
        end,
        v1
    )
    local v3 = {a1 or false}
    local v4 = React.useMemo(
        function()
            -- Line: 40
            -- upvalues: Signals (upval), a1 (val), GetConversationStore (upval), ConversationRoduxSeed (upval)
            return Signals.createComputed(function(a1_2)
                -- Line: 41
                -- upvalues: a1 (upval), GetConversationStore (upval), ConversationRoduxSeed (upval)
                if a1 == nil then
                    return false
                end

                local v1 = GetConversationStore(false).getConversation(a1, a1_2)
                local v2 = if v1 == nil then nil else if v1.id ~= a1 then nil else v1

                if ConversationRoduxSeed.isFriendsPlaceholderConversation(a1, v2) then
                    return false
                end

                return v2 == nil
            end)
        end,
        v3
    )
    v1 = SignalsReact.useSignalState(v2)
    local u22 = SignalsReact.useSignalState(v4)
    local v5 = {a1 or false, u22}

    React.useEffect(
        function()
            -- Line: 58
            -- upvalues: u22 (val), a1 (val), fetchConversationDetailsToSignals (upval), Logger (upval)
            if u22 and a1 then
                (fetchConversationDetailsToSignals(a1)):catch(function(a1_2)
                    -- Line: 60
                    -- upvalues: Logger (upval), a1 (upval)
                    Logger:warning((("Failed to fetch call button eligibility for %*: %*"):format(a1, (tostring(a1_2)))))
                end)
            end
        end,
        v5
    )

    return v1
end