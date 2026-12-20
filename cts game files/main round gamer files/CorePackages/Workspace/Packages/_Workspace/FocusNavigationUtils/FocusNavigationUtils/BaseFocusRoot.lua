-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.BaseFocusRoot
-- Decompile time: 1.69 ms

local Parent = script:FindFirstAncestor("FocusNavigationUtils").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local u12 = {BackgroundTransparency = 1, SelectionGroup = true}
u12.Size = UDim2.fromScale(1, 1)
local u17 = {
    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
}

return React.forwardRef(function(a1, a2)
    -- Line: 26
    -- upvalues: Cryo (val), u12 (val), u17 (val), React (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(
        u12,
        a1.frameProps or {},
        {ref = a2}
    )

    if a1.isIsolated then
        v1 = Cryo.Dictionary.union(u17, v1)
    end

    return React.createElement("Frame", v1, a1.children)
end)