-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Recipients.Recipient
-- Decompile time: 12.95 ms

local Parent = script:FindFirstAncestor("ShareSheet").Parent
local React = require(Parent.React)
local ConversationRecipient = require(script.Parent.Kinds.ConversationRecipient)

require(Parent.AppChat.GetExternalChatMessageSenderStore)
require(Parent.LuauPolyfill)
require(script.Parent.Kinds.RecipientKind)
require(Parent.Signals)

local UserRecipient = require(script.Parent.Kinds.UserRecipient)
local u41 = table.freeze({conversation = ConversationRecipient.kind, user = UserRecipient.kind})
local u44 = table.freeze({})

local function getKind(a1) -- Line: 38; upvalues: u41 (val)
    return u41[a1.kind]
end

return {
    canSend = function(a1, a2) -- Line: 107; upvalues: u41 (val)
        return u41[a2.kind].canSend(a1, a2)
    end,
    fromConversation = ConversationRecipient.create,
    fromUserId = UserRecipient.create,
    getName = function(a1, a2) -- Line: 115; upvalues: u41 (val)
        return u41[a1.kind].getName(a1, a2)
    end,
    getParticipantIds = function(a1, a2) -- Line: 119; upvalues: u41 (val); types: a2: string
        return u41[a1.kind].getParticipantIds(a1, a2)
    end,
    send = function(a1, a2, a3) -- Line: 111; upvalues: u41 (val); types: a3: string
        return u41[a2.kind].send(a1, a2, a3)
    end,
    useEligibleRecipients = function(a1) -- Line: 44; upvalues: React (val), u44 (val), u41 (val)
        local useMemo = React.useMemo
        local v1 = {a1.recipients}
        local u6 = useMemo(
            function() -- Line: 45; upvalues: a1 (val)
                local v1
                local v2 = {}
                local v3 = nil
                local v4 = nil

                for i, j in a1.recipients, v3, v4 do
                    v1 = v2[j.kind] or {}
                    table.insert(v1, j)

                    v2[j.kind] = v1
                end

                return v2
            end,
            v1
        )

        local function getKindProps(a1_2)
            -- Line: 55
            -- upvalues: u6 (val), u44 (upval), a1 (val)
            -- types: a1_2: string
            local v1 = {}
            local v2 = u6[a1_2] or u44
            v1.recipients = v2
            v1.isActive = a1.isActive
            v1.isGroupChatEnabled = a1.isGroupChatEnabled
            v1.maxCount = a1.maxCount

            return v1
        end

        local useEligibility = u41.conversation.useEligibility
        local v2 = {}
        local conversation = u6.conversation or u44
        v2.recipients = conversation
        v2.isActive = a1.isActive
        v2.isGroupChatEnabled = a1.isGroupChatEnabled
        v2.maxCount = a1.maxCount
        local u21 = useEligibility(v2)
        local useEligibility_2 = u41.user.useEligibility
        local v3 = {}
        local user = u6.user or u44
        v3.recipients = user
        v3.isActive = a1.isActive
        v3.isGroupChatEnabled = a1.isGroupChatEnabled
        v3.maxCount = a1.maxCount
        local u36 = useEligibility_2(v3)

        return React.useMemo(
            function() -- Line: 67; upvalues: u21 (val), u36 (val), a1 (val), u6 (val)
                local v1 = {conversation = u21, user = u36}
                local v2 = not a1.isActive

                for i, j in v1 do
                    if u6[i] and j.isLoading then
                        v2 = true
                    end
                end

                if v2 then
                    return {isLoading = true, recipients = {}}
                end

                local v3 = {}

                for k, n in a1.recipients do
                    if v1[n.kind].isEligible(n) then
                        table.insert(v3, n)

                        if a1.maxCount <= #v3 then
                            break
                        end
                    end
                end

                return {isLoading = false, recipients = v3}
            end,
            {u21, a1.isActive, a1.maxCount, a1.recipients, u6, u36}
        )
    end,
}