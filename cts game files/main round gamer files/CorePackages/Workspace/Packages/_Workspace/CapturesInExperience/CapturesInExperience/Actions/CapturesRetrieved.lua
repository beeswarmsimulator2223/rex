-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Actions.CapturesRetrieved
-- Decompile time: 1.06 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.Types)

return Rodux.makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 13
        return {captures = a1, selectedCapture = a2}
    end
)