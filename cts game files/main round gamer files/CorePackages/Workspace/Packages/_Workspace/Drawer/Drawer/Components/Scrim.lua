-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Drawer.Drawer.Components.Scrim
-- Decompile time: 1.61 ms

local Parent = script:FindFirstAncestor("Drawer").Parent
local React = require(Parent.React)
local useTokens = (require(Parent.Foundation)).Hooks.useTokens

return (React.forwardRef(function(a1, a2) -- Line: 16; upvalues: useTokens (val), React (val); types: a1: table
    local v1 = useTokens()
    local createElement = React.createElement
    local v2 = {
        ref = a2,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = a1.transparencyBinding,
        BackgroundColor3 = v1.Color.Common.Scrim.Color3,
        ClipsDescendants = false,
        Text = "",
        AutoButtonColor = false,
        ZIndex = a1.zIndex,
    }
    v2[React.Change.AbsoluteSize] = a1.onSizeChanged
    v2[React.Event.Activated] = a1.onActivated
    v2.BorderSizePixel = 0
    v2.Modal = a1.isModal

    return createElement("TextButton", v2, a1.children)
end))