-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.withIsGamepadInput
-- Decompile time: 1.49 ms

local Parent = script:FindFirstAncestor("RoactUtils").Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local useIsGamepad = require(script.Parent.Hooks.useIsGamepad)

return function(a1) -- Line: 12; upvalues: useIsGamepad (val), React (val), Dash (val)
    return function(a1_2) -- Line: 13; upvalues: useIsGamepad (upval), React (upval), a1 (val), Dash (upval)
        return React.createElement(
            a1,
            Dash.join(
                a1_2,
                {isGamepadInput = useIsGamepad()}
            )
        )
    end
end