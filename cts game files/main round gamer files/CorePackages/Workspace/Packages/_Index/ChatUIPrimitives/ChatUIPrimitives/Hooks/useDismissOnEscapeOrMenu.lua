-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Hooks.useDismissOnEscapeOrMenu
-- Decompile time: 1.45 ms

local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local React = require(Parent.React)

return function(a1, a2, a3, a4)
    -- Line: 20
    -- upvalues: UserInputService (val), GuiService (val), React (val)
    -- types: a1: boolean, a2: function, a3: userdata?, a4: userdata?
    local u5 = a3

    if not u5 then
        u5 = UserInputService
    end

    local u8 = a4

    if not u8 then
        u8 = GuiService
    end

    local v1 = {a1, a2, u5, u8}
    React.useEffect(
        function() -- Line: 28; upvalues: a1 (val), a2 (val), u5 (val), u8 (val)
            if not a1 then
                return
            end

            local u1 = false
            local u8_2 = u5.InputBegan:Connect(function(a1)
                -- Line: 40
                -- upvalues: u1 (ref), a2 (upval)
                -- types: a1: userdata
                if a1.KeyCode ~= Enum.KeyCode.Escape
                    and a1.KeyCode ~= Enum.KeyCode.ButtonB then
                    return
                end

                if u1 then
                    return
                end

                u1 = true
                a2()
            end)
            local u14 = u8.MenuOpened:Connect(function() -- Line: 33; upvalues: u1 (ref), a2 (upval)
                if u1 then
                    return
                end

                u1 = true
                a2()
            end)

            return function() -- Line: 46; upvalues: u8_2 (val), u14 (val)
                u8_2:Disconnect()
                u14:Disconnect()
            end
        end,
        v1
    )
end