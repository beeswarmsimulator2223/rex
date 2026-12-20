-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.useConsumeFocusConversationListRequest
-- Decompile time: 5.03 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local GetFriendsChatNavigationStore = require(FriendsChat.Stores.GetFriendsChatNavigationStore)
local isFocusRequestFresh = require(FriendsChat.Focus.isFocusRequestFresh)

return function(a1, a2)
    -- Line: 18
    -- upvalues: React (val), GetFriendsChatNavigationStore (val), Signals (val), isFocusRequestFresh (val)
    -- types: a2: function
    local v1 = {a1, a2}
    React.useEffect(
        function()
            -- Line: 22
            -- upvalues: GetFriendsChatNavigationStore (upval), Signals (upval), isFocusRequestFresh (upval), a1 (val)
            -- upvalues: a2 (val)
            local u2 = GetFriendsChatNavigationStore(false)
            return Signals.createEffect(function(a1_2)
                -- Line: 24
                -- upvalues: u2 (val), isFocusRequestFresh (upval), a1 (upval), a2 (upval)
                local v1 = u2.getConversationListFocusRequestTime(a1_2)

                if v1 == nil then
                    return
                end

                if not isFocusRequestFresh(v1, os.clock(), 5) then
                    u2.clearConversationListFocusRequest()
                    return
                end

                local v2 = a1(a1_2)

                if v2 == nil then
                    return
                end

                a2(v2)
                u2.clearConversationListFocusRequest()
            end)
        end,
        v1
    )
end