-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.GamePassConfig
-- Decompile time: 0.55 ms

local GamePassConfigTypes = require(script.GamePassConfigTypes)
return {
    createGamePassConfigStore = require(script.createGamePassConfigStore),
    getGamePassConfigStore = require(script.getGamePassConfigStore),
    GamePassConfigTypes = GamePassConfigTypes,
    INCOMPLETE_LIST_CODE = require(script.incompleteListCode),
    isManagedPricingEnabled = require(script.isManagedPricingEnabled),
}