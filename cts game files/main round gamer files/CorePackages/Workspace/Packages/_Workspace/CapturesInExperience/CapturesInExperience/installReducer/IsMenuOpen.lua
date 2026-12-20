-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.IsMenuOpen
-- Decompile time: 1.14 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local MenuClosed = require(Parent_2.Actions.MenuClosed)
local MenuOpened = require(Parent_2.Actions.MenuOpened)
local createReducer = Rodux.createReducer
local v1 = {}

v1[MenuClosed.name] = function(a1, a2) -- Line: 14; types: a1: boolean, a2: table
    return false
end

v1[MenuOpened.name] = function(a1, a2) -- Line: 18; types: a1: boolean, a2: table
    return true
end

return createReducer(false, v1)