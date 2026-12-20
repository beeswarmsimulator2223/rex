-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Reducers.Settings
-- Decompile time: 0.95 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Actions = script.Parent.Parent.Actions
local SetSettings = require(Actions.SetSettings)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetSettings.name] = function(a1, a2) -- Line: 12
    return {preferredTransparency = a2.preferredTransparency, reducedMotion = a2.reducedMotion}
end

return (createReducer(
    {preferredTransparency = 1, reducedMotion = false},
    v1
))