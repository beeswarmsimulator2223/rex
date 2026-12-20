-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Components.Menu.shouldUsePeekView
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("GameFilters")).Parent
local Responsive = require(Parent.Responsive)
local useBreakpointXOrSmaller = Responsive.useBreakpointXOrSmaller

return function() -- Line: 7; upvalues: useBreakpointXOrSmaller (val), Responsive (val)
    return useBreakpointXOrSmaller(Responsive.Keys.Small)
end