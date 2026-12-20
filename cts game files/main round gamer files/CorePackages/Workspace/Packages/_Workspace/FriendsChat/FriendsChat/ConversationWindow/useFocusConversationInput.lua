-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.useFocusConversationInput
-- Decompile time: 3.36 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local ChatUIPrimitives = require(Parent.ChatUIPrimitives)
local useFocusGuiObject = (require(Parent.ReactFocusNavigation)).useFocusGuiObject
local getFirstFocusableDescendant = (require(Parent.FocusNavigationUtils)).getFirstFocusableDescendant
local FFlagFriendsChatConversationListFocusNav = (require(Parent.SharedFlags)).FFlagFriendsChatConversationListFocusNav

return function(a1, a2, a3)
    -- Line: 28
    -- upvalues: ChatUIPrimitives (val), FFlagFriendsChatConversationListFocusNav (val), useFocusGuiObject (val)
    -- upvalues: React (val), getFirstFocusableDescendant (val)
    -- types: a1: table?, a2: boolean, a3: table?
    local u6 = ChatUIPrimitives.Hooks.useFocusInputBar()
    local focus = u6.focus

    if FFlagFriendsChatConversationListFocusNav then
        local u10 = useFocusGuiObject()
        local useCallback = React.useCallback
        local v1 = {a2, u6.focus, u10, a1, a3}
        focus = useCallback(
            function()
                -- Line: 40
                -- upvalues: a2 (val), a3 (val), a1 (val), getFirstFocusableDescendant (upval), u10 (val), u6 (val)
                if a2 then
                    u6.focus()
                    return
                end

                local current = if a3 == nil then nil else a3.current
                local current_2 = if a1 == nil then nil else a1.current

                if current == nil and current_2 ~= nil then
                    current = getFirstFocusableDescendant(current_2)
                end

                if current ~= nil then
                    u10(current)
                end
            end,
            v1
        )
    end

    return {ref = u6.ref, focus = focus}
end