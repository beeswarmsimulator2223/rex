-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.Wrappers.wrapForReactPortal
-- Decompile time: 1.36 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Foundation = require(Parent.Foundation)

local function u15(a1, a2) -- Line: 8; upvalues: React (val), Foundation (val)
    return React.createElement(
        Foundation.View,
        {
            BackgroundTransparency = 1,
            ZIndex = 5,
            Size = UDim2.new(1, 0, 1, 0),
            ref = a2,
            selectionGroup = {
                SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
            },
        },
        a1
    )
end

return function(a1, a2, a3) -- Line: 23; upvalues: ReactRoblox (val), u15 (val)
    return ReactRoblox.createPortal(u15(a1, a3), a2)
end