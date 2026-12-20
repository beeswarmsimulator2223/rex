-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.GamepadEnabled
-- Decompile time: 0.63 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent
local SetGamepadEnabled = require(Parent_2.Actions.SetGamepadEnabled)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetGamepadEnabled.name] = function(a1, a2) -- Line: 8
    return a2.gamepadEnabled
end

return (createReducer(false, v1))