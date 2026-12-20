-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.useNavigateBackOnConversationRemoval
-- Decompile time: 3.77 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ExpChatConversationListAdapter = require(script.Parent.Parent.ConversationList.ExpChatConversationListAdapter)

return function(a1)
    -- Line: 24
    -- upvalues: ExpChatConversationListAdapter (val), React (val), Signals (val), SignalsReact (val)
    -- types: a1: table
    local conversationId = a1.conversationId
    local onBack = a1.onBack
    local u5 = ExpChatConversationListAdapter.getConversationStore()
    local v1 = {u5, conversationId}
    local u16 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 29; upvalues: Signals (upval), u5 (val), conversationId (val)
                return Signals.createComputed(function(a1) -- Line: 30; upvalues: u5 (upval), conversationId (upval)
                    return u5.getConversation(conversationId, a1) ~= nil
                end)
            end,
            v1
        ))
    )
    local u20 = React.useRef(false)
    local v2 = {conversationId}

    React.useEffect(
        function() -- Line: 37; upvalues: u20 (val)
            u20.current = false
        end,
        v2
    )

    v2 = {u16, onBack}
    React.useEffect(
        function() -- Line: 40; upvalues: u16 (val), u20 (val), onBack (val)
            if u16 then
                u20.current = true
                return
            end

            if u20.current and onBack then
                u20.current = false
                onBack()
            end
        end,
        v2
    )
end