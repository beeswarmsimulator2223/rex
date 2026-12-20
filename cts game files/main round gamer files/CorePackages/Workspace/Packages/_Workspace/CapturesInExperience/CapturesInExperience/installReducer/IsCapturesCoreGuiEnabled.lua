-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.IsCapturesCoreGuiEnabled
-- Decompile time: 0.81 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local CapturesCoreGuiDisabled = require(Parent_2.Actions.CapturesCoreGuiDisabled)
local CapturesCoreGuiEnabled = require(Parent_2.Actions.CapturesCoreGuiEnabled)
local createReducer = Rodux.createReducer
local v1 = {}

v1[CapturesCoreGuiDisabled.name] = function(a1, a2) -- Line: 14; types: a1: boolean, a2: table
    return false
end

v1[CapturesCoreGuiEnabled.name] = function(a1, a2) -- Line: 18; types: a1: boolean, a2: table
    return true
end

return createReducer(true, v1)