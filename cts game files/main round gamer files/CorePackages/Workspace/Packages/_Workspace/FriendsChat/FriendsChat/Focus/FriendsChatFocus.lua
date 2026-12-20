-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Focus.FriendsChatFocus
-- Decompile time: 2.21 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local GetFriendsChatNavigationStore = require(FriendsChat.Stores.GetFriendsChatNavigationStore)
local FFlagFriendsChatConversationListFocusNav = require(FriendsChat.Parent.SharedFlags).FFlagFriendsChatConversationListFocusNav

local function getActiveConversationId(a1) -- Line: 21; upvalues: FFlagFriendsChatConversationListFocusNav (val)
    if FFlagFriendsChatConversationListFocusNav then
        return a1.getEffectiveConversationId(false)
    end

    return a1.getSelectedConversationId(false)
end

return {
    canFocus = function()
        -- Line: 30
        -- upvalues: FFlagFriendsChatConversationListFocusNav (val), GetFriendsChatNavigationStore (val)
        if FFlagFriendsChatConversationListFocusNav then
            return true
        end

        local v1 = GetFriendsChatNavigationStore(false)

        return (if not FFlagFriendsChatConversationListFocusNav then
            v1.getSelectedConversationId(false)
        else
            v1.getEffectiveConversationId(false))
            ~= nil
    end,
    focus = function(a1)
        -- Line: 37
        -- upvalues: GetFriendsChatNavigationStore (val), FFlagFriendsChatConversationListFocusNav (val)
        local v1 = GetFriendsChatNavigationStore(false)

        if FFlagFriendsChatConversationListFocusNav then
            local v2 = if not FFlagFriendsChatConversationListFocusNav then
                v1.getSelectedConversationId(false)
            else
                v1.getEffectiveConversationId(false)

            if v2 == nil then
                v1.requestFocusConversationList()
            else
                v1.requestFocusInputBar()
            end

            return nil
        end

        if v1.getSelectedConversationId(false) == nil or v1.getIsInputBarFocused(false) then
            return Enum.ContextActionResult.Pass
        end

        v1.requestFocusInputBar()

        return Enum.ContextActionResult.Sink
    end,
}