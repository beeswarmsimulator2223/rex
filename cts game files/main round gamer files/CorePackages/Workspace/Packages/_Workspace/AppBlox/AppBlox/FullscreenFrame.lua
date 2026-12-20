-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.FullscreenFrame
-- Decompile time: 2.04 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Display = require(Parent.Display)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSignalState = (require(Parent.SignalsReact)).useSignalState

return React.forwardRef(function(a1, a2)
    -- Line: 10
    -- upvalues: useSelector (val), useSignalState (val), Display (val), Cryo (val), React (val)
    local v1 = useSelector(function(a1) -- Line: 11
        return a1.GlobalGuiInset
    end)
    local v2 = useSignalState(Display.GetDisplayStore().getDeviceSafePadding)

    return React.createElement(
        "Frame",
        (Cryo.Dictionary.join(
            {
                BackgroundTransparency = 1,
                Position = UDim2.new(0, -v1.left - v2.left, 0, -v1.top - v2.top),
                Size = UDim2.new(1, v1.left + v1.right + v2.left + v2.right, 1, v1.top + v1.bottom + v2.top + v2.bottom),
                ref = a2,
            },
            a1 or {}
        ))
    )
end)