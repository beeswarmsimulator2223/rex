-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Actions.PromptTriggered
-- Decompile time: 2.25 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.Enums.PromptType)
require(Parent_2.Types)

return Rodux.makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 15
        return {promptData = a3, promptId = a1, promptType = a2}
    end
)