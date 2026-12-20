-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ExperienceGenre.syncExperienceGenreToGameInfo
-- Decompile time: 2.54 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local getGameInfoStore = require(DataHydration.Game.GameInfo.getGameInfoStore)
local FFlagLuaAppDataHydrationUpdateItem = require(Parent.SharedFlags).FFlagLuaAppDataHydrationUpdateItem

return {
    syncExperienceGenreToGameInfo = function(a1, a2, a3)
        -- Line: 8
        -- upvalues: FFlagLuaAppDataHydrationUpdateItem (val), getGameInfoStore (val)
        -- types: a1: number, a2: string?, a3: string?
        if not FFlagLuaAppDataHydrationUpdateItem then
            return
        end

        if not a2 and not a3 then
            return
        end

        ;(getGameInfoStore(false)).updateGameInfo(
            tostring(a1),
            {genreL1 = a2, genreL2 = a3}
        )
    end,
}