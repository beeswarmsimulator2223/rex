-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.getIsPioneerBuild
-- Decompile time: 2.79 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local PioneerInfo = require(Parent.PioneerUtils).PioneerInfo

return function() -- Line: 7; upvalues: PioneerInfo (val)
    return PioneerInfo.isDaveyBazooka()
end