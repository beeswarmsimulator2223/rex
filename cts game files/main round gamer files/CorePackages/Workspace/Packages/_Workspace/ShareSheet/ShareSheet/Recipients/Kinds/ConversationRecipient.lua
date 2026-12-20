-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Recipients.Kinds.ConversationRecipient
-- Decompile time: 3.10 ms

local ShareSheet = script:FindFirstAncestor("ShareSheet")
local Parent = ShareSheet.Parent
local React = require(Parent.React)
local ConversationUtils = require(ShareSheet.Utils.ConversationUtils)

require(Parent.AppChat.GetConversationListStore)
require(script.Parent.RecipientKind)

local useExternalChatConversationEligibility = require(Parent.AppChat.useExternalChatConversationEligibility)
local v1 = {
    useEligibility = function(a1) -- Line: 27; upvalues: React (val), useExternalChatConversationEligibility (val)
        local useMemo = React.useMemo
        local v1 = {a1.recipients}
        local u12 = useExternalChatConversationEligibility({
            conversations = useMemo(
                function() -- Line: 28; upvalues: a1 (val)
                    local v1 = table.create(#a1.recipients)

                    for i, j in a1.recipients do
                        v1[i] = j.conversation
                    end

                    return v1
                end,
                v1
            ),
            isActive = a1.isActive,
            isGroupChatEnabled = a1.isGroupChatEnabled,
            maxConversationCount = a1.maxCount,
        })

        return React.useMemo(
            function() -- Line: 43; upvalues: u12 (val)
                local u0 = {}

                for i, j in u12.eligibleConversations do
                    u0[j] = true
                end

                return {
                    isLoading = u12.isLoading,
                    isEligible = function(a1) -- Line: 50; upvalues: u0 (val)
                        return u0[a1.conversation] == true
                    end,
                }
            end,
            {u12}
        )
    end,
    canSend = function(a1, a2) -- Line: 59
        return a1.canSendToConversation(a2.conversation)
    end,
    send = function(a1, a2, a3) -- Line: 62
        return a1.sendToConversation(a2.conversation, a3)
    end,
    getName = function(a1) -- Line: 65; upvalues: ConversationUtils (val)
        return ConversationUtils.getDisplayName(a1.conversation)
    end,
    getParticipantIds = function(a1, a2) -- Line: 68
        local participants = a1.conversation.participants or {}
        local v1 = {}

        for i, j in participants do
            if j ~= a2 then
                table.insert(v1, j)
            end
        end

        return v1
    end,
}

return {
    create = function(a1) -- Line: 23
        return {kind = "conversation", id = a1.id, conversation = a1}
    end,
    kind = v1,
}