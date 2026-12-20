-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.MomentsCreationFlow
-- Decompile time: 1.55 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)

require(Parent_2.Types)

local MomentsCreationFlowClosed = require(Parent_2.Actions.MomentsCreationFlowClosed)
local MomentsCreationFlowOpened = require(Parent_2.Actions.MomentsCreationFlowOpened)
local u21 = {IsOpen = false}
local createReducer = Rodux.createReducer
local v1 = {}

v1[MomentsCreationFlowOpened.name] = function(a1, a2) -- Line: 25; upvalues: Cryo (val); types: a1: table
    return Cryo.Dictionary.join(
        a1,
        {IsOpen = true, Capture = a2.capture, SessionId = a2.sessionId}
    )
end

v1[MomentsCreationFlowClosed.name] = function(a1, a2) -- Line: 33; upvalues: u21 (val); types: a1: table, a2: table
    return u21
end

return createReducer(u21, v1)