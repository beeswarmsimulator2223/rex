-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Components.Menu.useTopBarHeightSelector
-- Decompile time: 0.53 ms

local Parent = (script:FindFirstAncestor("GameFilters")).Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function() -- Line: 7; upvalues: useSelector (val)
    return useSelector(function(a1) -- Line: 8
        return a1.TopBar.topBarHeight
    end)
end