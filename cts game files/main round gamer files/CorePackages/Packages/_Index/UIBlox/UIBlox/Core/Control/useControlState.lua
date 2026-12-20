-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Control.useControlState
-- Decompile time: 0.75 ms

local Parent = script.Parent.Parent
local Parent_3 = Parent.Parent.Parent
local React = require(Parent_3.React)
local ControlState = require(Parent.Control.Enum.ControlState)

return function() -- Line: 20; upvalues: React (val), ControlState (val)
    local v1, u5 = React.useState(ControlState.Initialize)
    return v1,
        (React.useCallback(
            function(a1, a2) -- Line: 23; upvalues: u5 (val)
                u5(a2)
            end,
            {}
        ))
end