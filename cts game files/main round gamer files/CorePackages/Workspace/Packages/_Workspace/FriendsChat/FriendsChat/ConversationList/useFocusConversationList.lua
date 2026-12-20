-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.useFocusConversationList
-- Decompile time: 3.66 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local useStableSignal = require(Parent.ChatUIPrimitives).Hooks.useStableSignal
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local useContainerFocusBehavior = ReactFocusNavigation.useContainerFocusBehavior
local FFlagFriendsChatConversationListFocusNav = require(Parent.SharedFlags).FFlagFriendsChatConversationListFocusNav
local FFlagFriendsChatUseViewRecyclerConversationList = require(FriendsChat.Flags.FFlagFriendsChatUseViewRecyclerConversationList)
local useConsumeFocusConversationListRequest = require(script.Parent.useConsumeFocusConversationListRequest)
local useFocusRecycledConversationList = require(script.Parent.useFocusRecycledConversationList)

return function(a1, a2)
    -- Line: 31
    -- upvalues: FFlagFriendsChatConversationListFocusNav (val), useFocusGuiObject (val), useStableSignal (val)
    -- upvalues: React (val), useConsumeFocusConversationListRequest (val)
    -- upvalues: FFlagFriendsChatUseViewRecyclerConversationList (val), useFocusRecycledConversationList (val)
    -- upvalues: useContainerFocusBehavior (val)
    -- types: a1: function, a2: string?
    local v1 = nil
    local v2 = nil
    local v3 = nil

    if FFlagFriendsChatConversationListFocusNav then
        local u7 = useFocusGuiObject()
        local u10, v4 = useStableSignal(nil)
        v2 = v4
        local v5 = {a1, u7}
        local v6 = React.useCallback(
            function(a1_2) -- Line: 49; upvalues: a1 (val), u7 (val); types: a1_2: userdata
                a1(false).resetAllTransparency()
                u7(a1_2)
            end,
            v5
        )

        useConsumeFocusConversationListRequest(u10, v6)

        local u32 = nil

        if FFlagFriendsChatUseViewRecyclerConversationList then
            local v7
            v5, v7 = useFocusRecycledConversationList(a2, v6)
            v3 = v5
            u32 = v7
        end

        local v8 = {u10, u32}
        v1 = useContainerFocusBehavior(
            React.useMemo(
                function() -- Line: 66; upvalues: u32 (ref), u10 (val)
                    return {
                        getTargets = function() -- Line: 68; upvalues: u32 (upval), u10 (upval)
                            if u32 ~= nil then
                                return u32()
                            end

                            local v1 = u10(false)

                            if v1 ~= nil then
                                return {v1}
                            end

                            return {}
                        end,
                    }
                end,
                v8
            ),
            nil
        )
    end

    return v1, v2, v3
end