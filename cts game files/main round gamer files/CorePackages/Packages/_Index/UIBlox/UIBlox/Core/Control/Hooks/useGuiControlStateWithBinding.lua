-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Control.Hooks.useGuiControlStateWithBinding
-- Decompile time: 1.48 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local React = require(Parent_3.React)
local ControlState = require(Parent_2.Core.Control.Enum.ControlState)
local useGuiControlState = require(Parent.Control.Hooks.useGuiControlState)

return function(a1, a2, a3)
    -- Line: 14
    -- upvalues: React (val), ControlState (val), useGuiControlState (val)
    -- types: a3: boolean
    local v1, u8 = React.useBinding(ControlState.Initialize)
    return (useGuiControlState(
        a1,
        React.useCallback(
            function(a1, a2_2) -- Line: 20; upvalues: u8 (val), a2 (val)
                u8((tostring(a2_2)))

                if a2 then
                    a2(a1, a2_2)
                end
            end,
            {}
        ),
        a3
    )), v1
end