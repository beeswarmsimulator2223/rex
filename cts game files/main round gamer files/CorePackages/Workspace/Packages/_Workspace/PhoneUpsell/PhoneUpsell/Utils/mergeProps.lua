-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PhoneUpsell.PhoneUpsell.Utils.mergeProps
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("PhoneUpsell")).Parent
local Cryo = require(Parent.Cryo)

return function(a1, a2) -- Line: 9; upvalues: Cryo (val)
    return Cryo.Dictionary.join(a1, a2)
end