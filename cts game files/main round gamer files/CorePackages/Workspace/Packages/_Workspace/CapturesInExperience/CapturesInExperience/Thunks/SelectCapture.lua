-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.SelectCapture
-- Decompile time: 1.32 ms

local Parent = script.Parent.Parent
local UpdateSelectedCaptures = require(Parent.Actions.UpdateSelectedCaptures)
local getUpdatedSelectedCapturesArray = require(Parent.Utils.getUpdatedSelectedCapturesArray)
local Constants = require(Parent.Constants)

require(Parent.Types)

return function(a1)
    -- Line: 9
    -- upvalues: Constants (val), UpdateSelectedCaptures (val), getUpdatedSelectedCapturesArray (val)
    return function(a1_2)
        -- Line: 10
        -- upvalues: Constants (upval), UpdateSelectedCaptures (upval), getUpdatedSelectedCapturesArray (upval)
        -- upvalues: a1 (val)
        local SelectedCaptures = (a1_2:getState())[Constants.RoduxKey].CaptureManager.SelectedCaptures
        a1_2:dispatch((UpdateSelectedCaptures((getUpdatedSelectedCapturesArray(SelectedCaptures, a1)))))
    end
end