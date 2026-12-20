-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountUpgrade.AccountUpgrade.MobilePage.useMobilePage
-- Decompile time: 0.71 ms

local Parent = (script:FindFirstAncestor("AccountUpgrade")).Parent
local Responsive = require(Parent.Responsive)

return function() -- Line: 8; upvalues: Responsive (val)
    return (Responsive.useBreakpointXOrSmaller(Responsive.Keys.Small))
end