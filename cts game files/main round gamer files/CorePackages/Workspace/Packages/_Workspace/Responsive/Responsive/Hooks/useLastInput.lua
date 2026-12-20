-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Responsive.Responsive.Hooks.useLastInput
-- Decompile time: 1.68 ms

local Responsive = script:FindFirstAncestor("Responsive")
local Parent = Responsive.Parent
local React = require(Parent.React)
local InputMode = require(Responsive.InputMode)

return function() -- Line: 6; upvalues: React (val), InputMode (val)
    local v1, u5 = React.useState(InputMode.last)
    React.useEffect(
        function() -- Line: 8; upvalues: u5 (val), InputMode (upval)
            u5(InputMode.last)

            local u7 = InputMode.connect(function() -- Line: 10; upvalues: u5 (upval), InputMode (upval)
                u5(InputMode.last)
            end)

            return function() -- Line: 13; upvalues: u7 (val)
                u7:disconnect()
            end
        end,
        {}
    )

    return v1 or ""
end