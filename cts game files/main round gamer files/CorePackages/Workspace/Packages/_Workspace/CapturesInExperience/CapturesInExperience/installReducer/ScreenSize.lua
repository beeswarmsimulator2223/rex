-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.ScreenSize
-- Decompile time: 1.48 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local ScreenSizeChanged = require(Parent_2.Actions.ScreenSizeChanged)
local v1 = Vector2.new(0, 0)
local createReducer = Rodux.createReducer
local v2 = {}

v2[ScreenSizeChanged.name] = function(a1, a2) -- Line: 13; types: a1: userdata, a2: table
    return a2.screenSize
end

return createReducer(v1, v2)