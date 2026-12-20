-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.isChatRegionLocked
-- Decompile time: 0.85 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)

return function() -- Line: 6; upvalues: UniversalAppPolicy (val)
    return UniversalAppPolicy.getAppFeaturePolicies().getExperienceChatAvailability()
        == "regionLocked"
end