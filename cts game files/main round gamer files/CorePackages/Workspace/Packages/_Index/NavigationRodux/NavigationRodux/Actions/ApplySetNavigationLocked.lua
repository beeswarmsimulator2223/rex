-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.Actions.ApplySetNavigationLocked
-- Decompile time: 1.05 ms

local Parent = script:FindFirstAncestor("NavigationRodux").Parent
local makeActionCreator = (require(Parent.Rodux)).makeActionCreator
local ArgCheck = require(Parent.ArgCheck)

return makeActionCreator(
    script.Name,
    function(a1) -- Line: 7; upvalues: ArgCheck (val)
        return {locked = ArgCheck.isType(a1, "boolean", "locked")}
    end
)