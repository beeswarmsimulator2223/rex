-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Reducers.displayOptions
-- Decompile time: 1.89 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent_2 = script.Parent.Parent
local SetScreenSize = require(Parent_2.Actions.SetScreenSize)
local createReducer = Rodux.createReducer
local v1 = {screenSize = Vector2.new(0, 0)}
local v2 = {}

v2[SetScreenSize.name] = function(a1, a2) -- Line: 18; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {screenSize = a2.screenSize}
    )
end

return createReducer(v1, v2)