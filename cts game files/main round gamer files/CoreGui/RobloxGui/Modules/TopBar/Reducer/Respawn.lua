-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Reducer.Respawn
-- Decompile time: 1.29 ms

local CorePackages = game:GetService("CorePackages")
local Parent_2 = script.Parent.Parent

if require(Parent_2.Flags.FFlagTopBarDeprecateRespawnRodux) then
    return nil
end

local Rodux = require(CorePackages.Packages.Rodux)
local Actions = script.Parent.Parent.Actions
local SetRespawnBehaviour = require(Actions.SetRespawnBehaviour)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetRespawnBehaviour.name] = function(a1, a2) -- Line: 20
    return {enabled = a2.respawnEnabled, customCallback = a2.customCallback}
end

return createReducer(
    {enabled = true},
    v1
)