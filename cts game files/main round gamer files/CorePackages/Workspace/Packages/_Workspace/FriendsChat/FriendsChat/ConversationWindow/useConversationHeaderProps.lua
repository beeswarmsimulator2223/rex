-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.useConversationHeaderProps
-- Decompile time: 4.69 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ExpChatConversationListAdapter = require(script.Parent.Parent.ConversationList.ExpChatConversationListAdapter)
local getFriendsChatHeaderProps = require(script.Parent.Parent.HeaderBar.getFriendsChatHeaderProps)

local function areSelectedHeaderFieldsEqual(a1, a2) -- Line: 38; upvalues: Cryo (val); types: a1: table?, a2: table?
    if a1 == a2 then
        return true
    end

    if a1 ~= nil and a2 ~= nil then
        local v1 = false

        if a1.title == a2.title then
            v1 = false

            if a1.titleForViewer == a2.titleForViewer then
                v1 = Cryo.List.equals(
                    a1.participants or {},
                    a2.participants or {}
                )
            end
        end

        return v1
    end

    return false
end

return function(a1)
    -- Line: 50
    -- upvalues: ExpChatConversationListAdapter (val), React (val), Signals (val), areSelectedHeaderFieldsEqual (val)
    -- upvalues: SignalsReact (val), getFriendsChatHeaderProps (val)
    -- types: a1: table
    local conversationId = a1.conversationId
    local hasConversationId = a1.hasConversationId
    local localUserId = a1.localUserId
    local u6 = ExpChatConversationListAdapter.getConversationStore()
    local v1 = {u6, conversationId, hasConversationId}
    local u18 = SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 56
                -- upvalues: Signals (upval), hasConversationId (val), u6 (val), conversationId (val)
                -- upvalues: areSelectedHeaderFieldsEqual (upval)
                return Signals.createComputed(
                    function(a1) -- Line: 57; upvalues: hasConversationId (upval), u6 (upval), conversationId (upval)
                        if not hasConversationId then
                            return nil
                        end

                        local v1 = u6.getConversation(conversationId, a1)

                        if v1 == nil then
                            return nil
                        end

                        return {
                            title = v1.title,
                            titleForViewer = v1.titleForViewer,
                            participants = v1.participants,
                        }
                    end,
                    areSelectedHeaderFieldsEqual
                )
            end,
            v1
        ))
    )

    return React.useMemo(
        function() -- Line: 74; upvalues: u18 (val), getFriendsChatHeaderProps (upval), localUserId (val)
            if u18 == nil then
                return nil
            end

            return getFriendsChatHeaderProps(u18, localUserId)
        end,
        {u18, localUserId}
    )
end