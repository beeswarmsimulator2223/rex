-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Actions.MomentsCreationFlowOpened
-- Decompile time: 0.82 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.Types)

return Rodux.makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 14; types: a2: string
        return {capture = a1, sessionId = a2}
    end
)