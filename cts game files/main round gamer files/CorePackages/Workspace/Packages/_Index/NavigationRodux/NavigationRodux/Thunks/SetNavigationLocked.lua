-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Thunks.SetNavigationLocked
-- Decompile time: 0.69 ms

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local ApplySetNavigationLocked = require(NavigationRodux.Actions.ApplySetNavigationLocked)
local ArgCheck = require(Parent.ArgCheck)

return function(a1) -- Line: 7; upvalues: ArgCheck (val), ApplySetNavigationLocked (val)
    ArgCheck.isType(a1, "boolean", "locked")
    return function(a1_2) -- Line: 10; upvalues: ApplySetNavigationLocked (upval), a1 (val)
        a1_2:dispatch((ApplySetNavigationLocked(a1)))
    end
end