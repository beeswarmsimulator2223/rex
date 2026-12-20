-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.BugReporterInExpBackdrop
-- Decompile time: 1.21 ms

local Parent = script:FindFirstAncestor("BugReporting").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useTokens = Foundation.Hooks.useTokens

return function(a1) -- Line: 16; upvalues: useTokens (val), React (val); types: a1: table
    local v1 = useTokens()
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Selectable = false,
            Active = true,
            BackgroundColor3 = v1.Color.Common.Backdrop.Color3,
            BackgroundTransparency = v1.Color.Common.Backdrop.Transparency,
            Size = UDim2.fromScale(1, 1),
        },
        a1.children
    )
end