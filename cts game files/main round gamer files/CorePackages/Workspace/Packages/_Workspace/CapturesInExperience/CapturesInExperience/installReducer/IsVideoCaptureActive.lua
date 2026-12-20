-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.IsVideoCaptureActive
-- Decompile time: 1.41 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local VideoCaptureStarted = require(Parent_2.Actions.VideoCaptureStarted)
local VideoCaptureStopped = require(Parent_2.Actions.VideoCaptureStopped)

require(Parent_2.Enums.CaptureTriggerType)

local createReducer = Rodux.createReducer
local v1 = {}

v1[VideoCaptureStarted.name] = function(a1, a2) -- Line: 22; types: a1: table
    return {status = true, triggerType = a2.triggerType}
end

v1[VideoCaptureStopped.name] = function(a1, a2) -- Line: 29; types: a1: table
    return {status = false, triggerType = a2.triggerType}
end

return createReducer(
    {status = false},
    v1
)