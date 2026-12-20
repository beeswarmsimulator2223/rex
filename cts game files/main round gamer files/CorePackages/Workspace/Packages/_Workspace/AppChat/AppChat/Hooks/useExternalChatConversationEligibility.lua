-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useExternalChatConversationEligibility
-- Decompile time: 5.21 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local createCurrentTimeSignal = require(Parent.SignalsUtils).createCurrentTimeSignal
local GetChatModerationStatusDataHydration = require(AppChat.Stores.GetChatModerationStatusDataHydration)

require(AppChat.Stores.GetConversationStore)

local getConversationSendEligibilityStatus = require(AppChat.Utils.getConversationSendEligibilityStatus)

local function areResultsEqual(a1, a2) -- Line: 29; types: a1: table, a2: table
    if a1.isLoading == a2.isLoading
        and #a1.eligibleConversations == #a2.eligibleConversations then
        for i, j in a1.eligibleConversations do
            if j ~= a2.eligibleConversations[i] then
                return false
            end
        end

        return true
    end

    return false
end

return function(a1)
    -- Line: 43
    -- upvalues: GetChatModerationStatusDataHydration (val), React (val), createCurrentTimeSignal (val), Signals (val)
    -- upvalues: getConversationSendEligibilityStatus (val), areResultsEqual (val), SignalsReact (val)
    -- types: a1: table
    local u2 = GetChatModerationStatusDataHydration()
    local u7 = React.useMemo(
        function() -- Line: 45; upvalues: createCurrentTimeSignal (upval)
            return createCurrentTimeSignal(1)
        end,
        {}
    )

    return SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 50
                -- upvalues: Signals (upval), a1 (val), u7 (val), getConversationSendEligibilityStatus (upval), u2 (val)
                -- upvalues: areResultsEqual (upval)
                return Signals.createComputed(
                    function(a1_2)
                        -- Line: 51
                        -- upvalues: a1 (upval), u7 (upval), getConversationSendEligibilityStatus (upval), u2 (upval)
                        local v1, v2
                        local v3 = {}

                        if not a1.isActive then
                            return {isLoading = true, eligibleConversations = v3}
                        end

                        local v4 = u7(a1_2)

                        for i, j in a1.conversations do
                            v1 = getConversationSendEligibilityStatus
                            v2 = {
                                allowConversationStatusLoading = false,
                                isAvailable = true,
                                conversation = j,
                                currentTimestamp = v4,
                                isGroupChatEnabled = a1.isGroupChatEnabled,
                                scope = a1_2,
                                timeoutStore = u2,
                            }
                            v1 = v1(v2)

                            if v1 == "loading" then
                                return {isLoading = true, eligibleConversations = {}}
                            end

                            if v1 == "eligible" then
                                table.insert(v3, j)

                                v2 = #v3

                                if a1.maxConversationCount <= v2 then
                                    break
                                end
                            end
                        end

                        return {isLoading = false, eligibleConversations = v3}
                    end,
                    areResultsEqual
                )
            end,
            {
                u7,
                a1.conversations,
                a1.isActive,
                a1.isGroupChatEnabled,
                a1.maxConversationCount,
                u2,
            }
        ))
    )
end