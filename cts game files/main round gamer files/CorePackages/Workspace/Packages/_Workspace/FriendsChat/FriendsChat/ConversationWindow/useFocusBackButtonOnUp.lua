-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.useFocusBackButtonOnUp
-- Decompile time: 2.62 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local useFocusGuiObject = (require(Parent.ReactFocusNavigation)).useFocusGuiObject
local shouldFocusBackButtonOnKey = require(script.Parent.shouldFocusBackButtonOnKey)

return function(a1, a2, a3)
    -- Line: 17
    -- upvalues: useFocusGuiObject (val), UserInputService (val), React (val), shouldFocusBackButtonOnKey (val)
    -- types: a1: table, a2: table?, a3: userdata?
    local u4 = useFocusGuiObject()
    local u6 = a3

    if not u6 then
        u6 = UserInputService
    end

    local v1 = {a2, u6}
    React.useEffect(
        function() -- Line: 27; upvalues: a2 (val), u6 (val), a1 (val), shouldFocusBackButtonOnKey (upval), u4 (val)
            if a2 == nil then
                return
            end

            local u6_2 = u6.InputBegan:Connect(function(a1_2)
                -- Line: 31
                -- upvalues: a1 (upval), u6 (upval), shouldFocusBackButtonOnKey (upval), a2 (upval), u4 (upval)
                -- types: a1_2: userdata
                local current = a1.current
                local v1 = false

                if current ~= nil then
                    v1 = u6:GetFocusedTextBox() == current
                end

                local Text = if current == nil then nil else current.Text

                if not shouldFocusBackButtonOnKey(a1_2.KeyCode, v1, Text) then
                    return
                end

                local current_2 = a2.current

                if current_2 == nil then
                    return
                end

                if current ~= nil then
                    current:ReleaseFocus()
                end

                u4(current_2)
            end)

            return function() -- Line: 47; upvalues: u6_2 (val)
                u6_2:Disconnect()
            end
        end,
        v1
    )
end