-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.IsOverlayFlashActive
-- Decompile time: 0.72 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local OverlayFlashActivated = require(Parent_2.Actions.OverlayFlashActivated)
local OverlayFlashDeactivated = require(Parent_2.Actions.OverlayFlashDeactivated)
local createReducer = Rodux.createReducer
local v1 = {}

v1[OverlayFlashActivated.name] = function(a1, a2) -- Line: 14; types: a1: boolean, a2: table
    return true
end

v1[OverlayFlashDeactivated.name] = function(a1, a2) -- Line: 18; types: a1: boolean, a2: table
    return false
end

return createReducer(false, v1)