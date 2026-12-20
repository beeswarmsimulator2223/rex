-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Actions.ToastTriggered
-- Decompile time: 0.95 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)

require(Parent_2.Enums.CapturesToastType)
require(Parent_2.Types)

return Rodux.makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 16
        return {toastType = a1, toastConfig = a2}
    end
)