-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Hooks.useFocusInputBar
-- Decompile time: 3.43 ms

local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local FocusNavigationContext = require(Parent.ReactFocusNavigation).FocusNavigationContext
local InputType = require(Parent.InputType)
local SharedFlags = require(Parent.SharedFlags)
local FFlagFriendsChatConversationListFocusNav = SharedFlags.FFlagFriendsChatConversationListFocusNav
local FFlagExpChatTabShortcutNav = SharedFlags.FFlagExpChatTabShortcutNav
local u36 = FFlagFriendsChatConversationListFocusNav or FFlagExpChatTabShortcutNav

return function(a1)
    -- Line: 44
    -- upvalues: u36 (val), React (val), FocusNavigationContext (val), InputType (val), UserInputService (val)
    -- upvalues: GuiService (val), Players (val)
    -- types: a1: table?
    local u7 = nil

    if u36 then
        u7 = React.useContext(FocusNavigationContext)
    end

    local v1 = React.useRef(nil)
    local u13 = a1 or v1
    local u17 = React.useRef(false)
    local v2 = {u13, u7}
    local v3 = React.useCallback(
        function()
            -- Line: 55
            -- upvalues: u13 (val), u36 (upval), InputType (upval), UserInputService (upval), u7 (ref)
            -- upvalues: GuiService (upval), u17 (val)
            task.delay(
                0,
                function()
                    -- Line: 59
                    -- upvalues: u13 (upval), u36 (upval), InputType (upval), UserInputService (upval), u7 (upval)
                    -- upvalues: GuiService (upval), u17 (upval)
                    local current = u13.current

                    if current == nil then
                        return
                    end

                    if u36 then
                        if (InputType.getInputGroup(UserInputService:GetLastInputType()))
                            ~= InputType.InputTypeConstants.Gamepad then
                            GuiService.SelectedCoreObject = nil
                        elseif u7 ~= nil then
                            u7:focusGuiObject(current, false)
                        end
                    end

                    if not current:IsFocused() then
                        u17.current = true
                        current:CaptureFocus()
                    end
                end
            )
        end,
        v2
    )

    React.useEffect(
        function() -- Line: 84; upvalues: u17 (val), Players (upval)
            return function() -- Line: 85; upvalues: u17 (upval), Players (upval)
                if not u17.current then
                    return
                end

                local LocalPlayer = Players.LocalPlayer

                if LocalPlayer then
                    local TextBox = Instance.new("TextBox")
                    TextBox.Visible = false
                    TextBox.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui")

                    TextBox:CaptureFocus()
                    TextBox:ReleaseFocus()
                    TextBox:Destroy()
                end
            end
        end,
        {}
    )

    return {ref = u13, focus = v3}
end