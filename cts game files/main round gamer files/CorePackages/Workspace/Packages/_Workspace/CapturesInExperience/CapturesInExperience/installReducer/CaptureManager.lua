-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.CaptureManager
-- Decompile time: 2.71 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local Cryo = require(Parent.Cryo)

require(Parent_2.Types)

local CapturesRetrieved = require(Parent_2.Actions.CapturesRetrieved)
local CaptureManagerClosed = require(Parent_2.Actions.CaptureManagerClosed)
local CaptureManagerOpened = require(Parent_2.Actions.CaptureManagerOpened)
local UpdateSelectedCaptures = require(Parent_2.Actions.UpdateSelectedCaptures)
local createReducer = Rodux.createReducer
local v1 = {}

v1[CaptureManagerClosed.name] = function(a1, a2) -- Line: 24; upvalues: Cryo (val); types: a1: table, a2: table
    return Cryo.Dictionary.join(
        a1,
        {IsOpen = false, SelectedCaptures = {}}
    )
end

v1[CaptureManagerOpened.name] = function(a1, a2) -- Line: 31; upvalues: Cryo (val); types: a1: table, a2: table
    return Cryo.Dictionary.join(
        a1,
        {IsOpen = true}
    )
end

v1[CapturesRetrieved.name] = function(a1, a2) -- Line: 37; upvalues: Cryo (val); types: a1: table
    local join = Cryo.Dictionary.join
    local v1 = {}
    local IsOpen = a1.IsOpen and #a2.captures > 0
    v1.IsOpen = IsOpen
    v1.SelectedCaptures = {}

    return join(a1, v1)
end

v1[UpdateSelectedCaptures.name] = function(a1, a2) -- Line: 44; upvalues: Cryo (val); types: a1: table
    return Cryo.Dictionary.join(
        a1,
        {SelectedCaptures = a2.selectedCaptures}
    )
end

return createReducer(
    {IsOpen = false, SelectedCaptures = {}},
    v1
)