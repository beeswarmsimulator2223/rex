-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.useConsumeFocusInputBarRequest
-- Decompile time: 2.36 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local GetFriendsChatNavigationStore = require(FriendsChat.Stores.GetFriendsChatNavigationStore)
local isFocusRequestFresh = require(FriendsChat.Focus.isFocusRequestFresh)

return function(a1)
    -- Line: 24
    -- upvalues: React (val), GetFriendsChatNavigationStore (val), Signals (val), isFocusRequestFresh (val)
    -- types: a1: function
    local v1 = {a1}
    React.useEffect(
        function()
            -- Line: 25
            -- upvalues: GetFriendsChatNavigationStore (upval), Signals (upval), isFocusRequestFresh (upval), a1 (val)
            local u2 = GetFriendsChatNavigationStore(false)
            return Signals.createEffect(function(a1_2)
                -- Line: 27
                -- upvalues: u2 (val), isFocusRequestFresh (upval), a1 (upval)
                local v1 = u2.getFocusInputBarRequestTime(a1_2)

                if v1 == nil then
                    return
                end

                if isFocusRequestFresh(v1, os.clock(), 5) then
                    a1()
                end

                u2.clearFocusInputBarRequest()
            end)
        end,
        v1
    )
end