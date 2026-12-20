-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceQuestionnaire.getExperienceQuestionnaireStore
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createExperienceQuestionnaireStore = require(script.Parent.createExperienceQuestionnaireStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createExperienceQuestionnaireStore (val)
    return createExperienceQuestionnaireStore()
end)