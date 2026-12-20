-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.SaveCapturesPromptFinished
-- Decompile time: 1.08 ms

local Parent_2 = script.Parent.Parent
local CaptureService = game:GetService("CaptureService")
local PromptDismissed = require(Parent_2.Actions.PromptDismissed)

return function(a1, a2) -- Line: 7; upvalues: PromptDismissed (val), CaptureService (val); types: a2: table
    return function(a1_2) -- Line: 8; upvalues: PromptDismissed (upval), a1 (val), CaptureService (upval), a2 (val)
        a1_2:dispatch((PromptDismissed(a1)))
        CaptureService:OnSavePromptFinished(a1, a2)
    end
end