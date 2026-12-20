-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Actions.VoiceChangerFeedbackWasDisabled
-- Decompile time: 0.53 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local dependencies = require(CrossExperience.dependencies)

require(CrossExperience.Types)

return dependencies.Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 7
        return {payload = a1}
    end
)