-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Actions.ComposerOpened
-- Decompile time: 0.79 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.Types)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 12
        return {capture = a1}
    end
)