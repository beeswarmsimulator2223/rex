-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.IsOverlayActive
-- Decompile time: 1.40 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local OverlayActivated = require(Parent_2.Actions.OverlayActivated)
local OverlayDeactivated = require(Parent_2.Actions.OverlayDeactivated)
local createReducer = Rodux.createReducer
local v1 = {}

v1[OverlayActivated.name] = function(a1, a2) -- Line: 14; types: a1: boolean, a2: table
    return true
end

v1[OverlayDeactivated.name] = function(a1, a2) -- Line: 18; types: a1: boolean, a2: table
    return false
end

return createReducer(false, v1)