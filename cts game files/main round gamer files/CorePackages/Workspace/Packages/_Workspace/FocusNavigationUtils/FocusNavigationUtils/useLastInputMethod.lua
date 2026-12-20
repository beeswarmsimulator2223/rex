-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.useLastInputMethod
-- Decompile time: 1.84 ms

local UserInputService = game:GetService("UserInputService")
local Parent_2 = script.Parent.Parent
local React = require(Parent_2.React)
local getInputMethod = require(script.Parent.getInputMethod)

return function() -- Line: 11; upvalues: getInputMethod (val), UserInputService (val), React (val)
    local v1, u11 = React.useState(getInputMethod(UserInputService:GetLastInputType()) or "None")
    React.useEffect(
        function() -- Line: 14; upvalues: UserInputService (upval), getInputMethod (upval), u11 (val)
            local u5 = UserInputService.LastInputTypeChanged:Connect(function(a1)
                -- Line: 15
                -- upvalues: getInputMethod (upval), u11 (upval)
                local v1 = getInputMethod(a1)

                if v1 then
                    u11(v1)
                end
            end)
            return function() -- Line: 22; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        {}
    )

    return v1
end