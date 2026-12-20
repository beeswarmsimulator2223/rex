-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Reducer.Health
-- Decompile time: 1.41 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Actions = script.Parent.Parent.Actions
local UpdateHealth = require(Actions.UpdateHealth)
local SetIsDead = require(Actions.SetIsDead)

if require(CorePackages.Workspace.Packages.CoreGuiCommon).Flags.FFlagTopBarSignalizeHealthBar then
    return nil
end

local createReducer = Rodux.createReducer
local v1 = {}

v1[UpdateHealth.name] = function(a1, a2) -- Line: 25
    return {isDead = a1.isDead, currentHealth = a2.health, maxHealth = a2.maxHealth}
end

v1[SetIsDead.name] = function(a1, a2) -- Line: 33
    return {
        isDead = a2.isDead,
        currentHealth = a1.currentHealth,
        maxHealth = a1.maxHealth,
    }
end

return (createReducer(
    {isDead = false, currentHealth = 100, maxHealth = 100},
    v1
))