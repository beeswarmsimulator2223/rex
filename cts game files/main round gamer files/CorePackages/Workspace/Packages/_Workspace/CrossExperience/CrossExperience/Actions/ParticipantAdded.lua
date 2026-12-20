-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Actions.ParticipantAdded
-- Decompile time: 0.71 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local dependencies = require(CrossExperience.dependencies)

require(CrossExperience.Types)

return dependencies.Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 7
        return {payload = {participant = a1}}
    end
)