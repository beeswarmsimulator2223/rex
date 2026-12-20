-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Actions.ParticipantAudioFocusChanged
-- Decompile time: 0.70 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local dependencies = require(CrossExperience.dependencies)

require(CrossExperience.Types)

return dependencies.Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 6
        return {payload = a1}
    end
)