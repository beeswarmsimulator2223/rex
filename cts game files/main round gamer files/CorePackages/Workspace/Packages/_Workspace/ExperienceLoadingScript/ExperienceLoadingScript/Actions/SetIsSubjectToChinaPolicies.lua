-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceLoadingScript.ExperienceLoadingScript.Actions.SetIsSubjectToChinaPolicies
-- Decompile time: 0.97 ms

local Parent = script:FindFirstAncestor("ExperienceLoadingScript").Parent
local Rodux = require(Parent.Rodux)
local ArgCheck = require(Parent.ArgCheck)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 7; upvalues: ArgCheck (val)
        ArgCheck.isType(a1, "boolean", "SetIsSubjectToChinaPolicies action expects isSubjectToChinaPolicies to be a boolean")
        return {isSubjectToChinaPolicies = a1}
    end
)