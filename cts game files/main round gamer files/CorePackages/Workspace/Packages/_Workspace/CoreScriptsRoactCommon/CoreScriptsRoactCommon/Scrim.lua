-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Scrim
-- Decompile time: 1.02 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 15
        -- upvalues: useTokens (val), React (val), View (val)
        -- types: a1: table
        return React.createElement(
            View,
            {
                tag = "size-full",
                backgroundStyle = (useTokens()).Color.Common.Scrim,
                Visible = a1 and a1.Visible,
                ZIndex = a1 and a1.ZIndex,
            }
        )
    end)
)