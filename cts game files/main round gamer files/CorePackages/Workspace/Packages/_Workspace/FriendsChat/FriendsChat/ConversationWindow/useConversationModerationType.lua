-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.useConversationModerationType
-- Decompile time: 5.26 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ConversationChannels = require(Parent.AppChat.ConversationChannels)
local ExpChatConversationListAdapter = require(script.Parent.Parent.ConversationList.ExpChatConversationListAdapter)

local function toConversationModerationType(a1)
    -- Line: 29
    -- upvalues: ConversationChannels (val)
    -- types: a1: string?
    if a1 ~= ConversationChannels.ModerationType.TrustedComms
        and a1 ~= ConversationChannels.ModerationType.Moderated
        and a1 ~= ConversationChannels.ModerationType.Invalid
        and a1 ~= ConversationChannels.ModerationType.UnknownType then
        return nil
    end

    return a1
end

return function(a1)
    -- Line: 41
    -- upvalues: ExpChatConversationListAdapter (val), React (val), Signals (val), ConversationChannels (val)
    -- upvalues: SignalsReact (val)
    -- types: a1: table
    local conversationId = a1.conversationId
    local hasConversationId = a1.hasConversationId
    local u5 = ExpChatConversationListAdapter.getConversationStore()

    return (SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 46
                -- upvalues: Signals (upval), hasConversationId (val), u5 (val), conversationId (val)
                -- upvalues: ConversationChannels (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 47
                    -- upvalues: hasConversationId (upval), u5 (upval), conversationId (upval)
                    -- upvalues: ConversationChannels (upval)
                    if not hasConversationId then
                        return nil
                    end

                    local v1 = u5.getConversation(conversationId, a1)

                    if v1 == nil then
                        return nil
                    end

                    local moderationType = v1.moderationType

                    if moderationType ~= ConversationChannels.ModerationType.TrustedComms
                        and moderationType ~= ConversationChannels.ModerationType.Moderated
                        and moderationType ~= ConversationChannels.ModerationType.Invalid
                        and moderationType ~= ConversationChannels.ModerationType.UnknownType then
                        return nil
                    end

                    return moderationType
                end)
            end,
            {u5, conversationId, hasConversationId}
        ))
    ))
end