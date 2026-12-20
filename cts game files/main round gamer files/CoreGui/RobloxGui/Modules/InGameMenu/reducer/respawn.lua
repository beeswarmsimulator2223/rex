-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.reducer.respawn
-- Decompile time: 1.89 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Cryo = InGameMenuDependencies.Cryo
local Rodux = InGameMenuDependencies.Rodux
local Parent = script.Parent.Parent
local SetRespawning = require(Parent.Actions.SetRespawning)
local SetRespawnBehavior = require(Parent.Actions.SetRespawnBehavior)
local SetMenuOpen = require(Parent.Actions.SetMenuOpen)
local SetCurrentPage = require(Parent.Actions.SetCurrentPage)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetRespawning.name] = function(a1, a2) -- Line: 20; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {dialogOpen = a2.respawning}
    )
end

v1[SetMenuOpen.name] = function(a1, a2) -- Line: 25; upvalues: Cryo (val)
    if not a2.menuOpen then
        return Cryo.Dictionary.join(
            a1,
            {dialogOpen = false}
        )
    end

    return a1
end

v1[SetCurrentPage.name] = function(a1, a2) -- Line: 35; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {dialogOpen = false}
    )
end

v1[SetRespawnBehavior.name] = function(a1, a2) -- Line: 40
    local dialogOpen = a1.dialogOpen

    if not a2.respawnEnabled then
        dialogOpen = false
    end

    return {
        customCallback = a2.customCallback,
        enabled = a2.respawnEnabled,
        dialogOpen = dialogOpen,
    }
end

return createReducer(
    {dialogOpen = false, enabled = true},
    v1
)