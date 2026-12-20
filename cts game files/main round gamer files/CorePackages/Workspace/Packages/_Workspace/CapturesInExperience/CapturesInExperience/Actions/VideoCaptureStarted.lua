-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Actions.VideoCaptureStarted
-- Decompile time: 0.71 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.Enums.CaptureTriggerType)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 12
        return {triggerType = a1}
    end
)