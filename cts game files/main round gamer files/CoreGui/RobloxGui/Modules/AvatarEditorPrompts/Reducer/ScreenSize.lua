-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Reducer.ScreenSize
-- Decompile time: 0.94 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local ScreenSizeUpdated = require(Parent.Actions.ScreenSizeUpdated)
local createReducer = Rodux.createReducer
local v1 = Vector2.new(0, 0)
local v2 = {}

v2[ScreenSizeUpdated.name] = function(a1, a2) -- Line: 11
    return a2.screenSize
end

return (createReducer(v1, v2))