-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceLoadingScript.ExperienceLoadingScript.Thunks.GetIsSubjectToChinaPolicies
-- Decompile time: 1.15 ms

local ExperienceLoadingScript = script:FindFirstAncestor("ExperienceLoadingScript")
local Parent = ExperienceLoadingScript.Parent
local CachedPolicyService = require(Parent.CachedPolicyService)
local SetIsSubjectToChinaPolicies = require(ExperienceLoadingScript.Actions.SetIsSubjectToChinaPolicies)

return function() -- Line: 7; upvalues: CachedPolicyService (val), SetIsSubjectToChinaPolicies (val)
    return function(a1) -- Line: 8; upvalues: CachedPolicyService (upval), SetIsSubjectToChinaPolicies (upval)
        coroutine.wrap(function()
            -- Line: 9
            -- upvalues: CachedPolicyService (upval), a1 (val), SetIsSubjectToChinaPolicies (upval)
            local v1 = CachedPolicyService:IsSubjectToChinaPolicies()
            a1:dispatch((SetIsSubjectToChinaPolicies(v1)))
        end)()
    end
end