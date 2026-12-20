-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceGuidelines.getExperienceGuidelinesStore
-- Decompile time: 0.89 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createExperienceGuidelinesStore = require(script.Parent.createExperienceGuidelinesStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createExperienceGuidelinesStore (val)
    return createExperienceGuidelinesStore()
end)