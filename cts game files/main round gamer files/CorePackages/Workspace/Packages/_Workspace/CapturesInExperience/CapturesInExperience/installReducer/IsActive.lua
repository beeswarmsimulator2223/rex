-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.IsActive
-- Decompile time: 0.98 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local CapturesActivated = require(Parent_2.Actions.CapturesActivated)
local CapturesDeactivated = require(Parent_2.Actions.CapturesDeactivated)
local createReducer = Rodux.createReducer
local v1 = {}

v1[CapturesActivated.name] = function(a1, a2) -- Line: 14; types: a1: boolean, a2: table
    return true
end

v1[CapturesDeactivated.name] = function(a1, a2) -- Line: 18; types: a1: boolean, a2: table
    return false
end

return createReducer(false, v1)