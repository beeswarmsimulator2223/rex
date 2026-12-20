-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Reducers.displayOptions
-- Decompile time: 0.83 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent_2 = script.Parent.Parent
local SetScreenSize = require(Parent_2.Actions.SetScreenSize)
local createReducer = Rodux.createReducer
local v1 = {screenSize = Vector2.new(0, 0)}
local v2 = {}

v2[SetScreenSize.name] = function(a1, a2) -- Line: 13; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {screenSize = a2.screenSize}
    )
end

return createReducer(v1, v2)