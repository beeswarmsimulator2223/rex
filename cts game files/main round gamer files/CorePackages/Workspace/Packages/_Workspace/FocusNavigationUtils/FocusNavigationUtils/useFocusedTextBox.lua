-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useFocusedTextBox
-- Decompile time: 2.04 ms

local UserInputService = game:GetService("UserInputService")
local Parent = (script:FindFirstAncestor("FocusNavigationUtils")).Parent
local React = require(Parent.React)

return function(a1, a2)
    -- Line: 9
    -- upvalues: React (val), UserInputService (val)
    -- types: a1: function?, a2: function?
    local v1, u6 = React.useState(nil)
    local v2 = {u6}

    React.useEffect(
        function() -- Line: 11; upvalues: UserInputService (upval), u6 (val), a1 (val), a2 (val)
            local u5 = UserInputService.TextBoxFocused:Connect(function(a1_2)
                -- Line: 12
                -- upvalues: u6 (upval), a1 (upval)
                -- types: a1_2: userdata
                u6(a1_2)

                if a1 then
                    a1(a1_2)
                end
            end)
            local u11 = UserInputService.TextBoxFocusReleased:Connect(function(a1)
                -- Line: 20
                -- upvalues: u6 (upval), a2 (upval)
                -- types: a1: userdata
                u6(nil)

                if a2 then
                    a2(a1)
                end
            end)

            return function() -- Line: 28; upvalues: u5 (val), u11 (val)
                u5:Disconnect()
                u11:Disconnect()
            end
        end,
        v2
    )

    return v1
end