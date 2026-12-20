-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Utils.refreshStoreForGameItem
-- Decompile time: 2.57 ms

local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent
local DataHydration = require(Parent.DataHydration)
local GameItemDetailsStoreRefreshSkippedCounter = require(ExperienceStoreServerDrivenUi.Events.GameItemDetailsStoreRefreshSkippedCounter)
local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local logCounter = require(ExperienceStoreServerDrivenUi.Utils.logCounter)
local Players = game:GetService("Players")

return function(a1)
    -- Line: 16
    -- upvalues: GameItemType (val), DataHydration (val), Players (val), logCounter (val)
    -- upvalues: GameItemDetailsStoreRefreshSkippedCounter (val)
    if a1.itemType == GameItemType.GamePass then
        DataHydration.Game.getGamePassStore(false).fetchPassesForUniverse(a1.universeId)
        return
    end

    if a1.itemType == GameItemType.DeveloperProduct then
        local v1 = DataHydration.Game.getGameInfoStore(false).getGameInfo(a1.universeId).data(false)
        local rootPlaceId = v1 and v1.rootPlaceId
        local LocalPlayer = Players.LocalPlayer

        if rootPlaceId == nil then
            if v1 ~= nil then
                logCounter(GameItemDetailsStoreRefreshSkippedCounter)
            end

            return
        end

        if LocalPlayer == nil then
            return
        end

        ;(DataHydration.Game.getGameDeveloperProductStore(false)).fetchStatuses(tostring(LocalPlayer.UserId), (tostring(rootPlaceId)))
    end
end