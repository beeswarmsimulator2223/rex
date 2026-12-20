-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.TopBar.getScrollAwayHeaderPosition
-- Decompile time: 1.41 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local AppNavBar = require(Parent.AppNavBar)

require(Parent.React)

local VisibilityControl = AppNavBar.VisibilityControl
local FFlagAppIaScrollAway = require(Parent.SharedFlags).FFlagAppIaScrollAway

return function(a1, a2)
    -- Line: 17
    -- upvalues: FFlagAppIaScrollAway (val), AppNavBar (val), VisibilityControl (val)
    -- types: a1: number, a2: boolean?
    if FFlagAppIaScrollAway and not a2 and AppNavBar.getScrollAwayEnabled() then
        return (VisibilityControl.getHeaderBinding()):map(function(a1_2)
            -- Line: 21
            -- upvalues: a1 (val)
            -- types: a1_2: number
            return UDim2.new(0, 0, 0, (a1_2 - 1) * (a1 + 36))
        end)
    end

    return nil
end