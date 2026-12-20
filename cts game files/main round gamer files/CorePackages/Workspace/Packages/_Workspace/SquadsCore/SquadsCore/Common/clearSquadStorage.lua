-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Common.clearSquadStorage
-- Decompile time: 1.04 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local AppStorageService = game:GetService("AppStorageService")
local Constants = require(SquadsCore.Common.Constants)
local RoduxSquads = require(SquadsCore.RoduxSquads)

return function() -- Line: 8; upvalues: AppStorageService (val), Constants (val), RoduxSquads (val)
    AppStorageService:SetItem(Constants.ACTIVE_SQUAD_APP_STORAGE_KEY, "")
    AppStorageService:Flush()
    RoduxSquads.PersistManagers.currentSquadPersistManager.reset()
end